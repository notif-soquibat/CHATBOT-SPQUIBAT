import ldap from 'ldapjs';

const LDAP_URL = process.env.LDAP_URL || 'ldap://172.16.1.22:389';
const DOMAIN = process.env.LDAP_DOMAIN || 'soquibat-group.local';
const DOMAIN_NETBIOS = process.env.LDAP_NETBIOS || 'SOQUIBAT-GROUP';

const NODE_ENV = process.env.NODE_ENV || 'development';
const DEV_USERNAME = process.env.DEV_USERNAME || 'faten.mekni';
const DEV_PASSWORD = process.env.DEV_PASSWORD || 'admin123';

const createClient = () => {
  return ldap.createClient({
    url: LDAP_URL,
    timeout: 5000,
    connectTimeout: 5000
  });
};

const tryBind = (client, bindDn, password) => {
  return new Promise((resolve, reject) => {
    client.bind(bindDn, password, (err) => {
      if (err) return reject(err);
      resolve();
    });
  });
};

export const authenticate = async (username, password) => {
  // 1. Bypass Dev
  if (NODE_ENV === 'development' && username === DEV_USERNAME && password === DEV_PASSWORD) {
    console.log(`[DEV AUTH] Bypass LDAP activé pour : ${DEV_USERNAME}`);
    return {
      username: DEV_USERNAME,
      displayName: 'Faten Mekni (Dev)',
      email: `${DEV_USERNAME}@${DOMAIN}`,
      isDevUser: true
    };
  }

  // 2. Normalisation du nom d'utilisateur
  let baseUsername = (username || '').trim();
  if (baseUsername.includes('\\')) baseUsername = baseUsername.split('\\')[1];
  if (baseUsername.includes('@')) baseUsername = baseUsername.split('@')[0];

  if (!baseUsername || !password) {
    throw new Error("Nom d'utilisateur et mot de passe requis.");
  }

  const netbiosFormat = `${DOMAIN_NETBIOS}\\${baseUsername}`;
  const upnFormat = `${baseUsername}@${DOMAIN}`;

  let client = createClient();
  client.on('error', (err) => console.error('[LDAP Socket Error]', err.message));

  try {
    console.log(`[LDAP] Tentative NetBIOS : ${netbiosFormat}`);
    await tryBind(client, netbiosFormat, password);
    client.unbind(() => {});
  } catch (err1) {
    try { client.destroy(); } catch (_) {}
    client = createClient(); // Nouveau client propre pour la 2ème tentative
    client.on('error', (err) => console.error('[LDAP Socket Error]', err.message));

    try {
      console.log(`[LDAP] Tentative UPN : ${upnFormat}`);
      await tryBind(client, upnFormat, password);
      client.unbind(() => {});
    } catch (err2) {
      try { client.destroy(); } catch (_) {}
      console.error(`❌ [LDAP] Authentification échouée pour ${baseUsername}`);
      throw new Error('Identifiants incorrects ou compte verrouillé.');
    }
  }

  return {
    username: baseUsername,
    displayName: baseUsername,
    email: `${baseUsername}@${DOMAIN}`,
    isDevUser: false
  };
};