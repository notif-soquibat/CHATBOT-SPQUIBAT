/** @type {import('tailwindcss').Config} */
export default {
  content: [
    "./index.html",
    "./src/**/*.{js,ts,jsx,tsx}",
  ],
  theme: {
    extend: {
      colors: {
        soquibat: {
          blue: '#0A387E',       // Bleu Roi SOQUIBAT
          blueDark: '#072656',   // Bleu foncé pour les boutons et contrastes
          blueLight: '#EBF1FB',  // Fond bleuté doux pour les bulles
          orange: '#F36F21',     // Orange dynamique SOQUIBAT
          orangeHover: '#D9580F'
        }
      }
    },
  },
  plugins: [],
}