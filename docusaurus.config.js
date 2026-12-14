const deploymentHost = process.env.VERCEL_PROJECT_PRODUCTION_URL || process.env.VERCEL_URL

/** @type {import('@docusaurus/types').Config} */
module.exports = {
  title: 'EduCentral',
  favicon: 'img/educentral-icon.ico',
  tagline: 'Manual de desarrollo',
  url: process.env.SITE_URL || (deploymentHost ? 'https://' + deploymentHost : 'http://localhost:3000'),
  baseUrl: '/',
  trailingSlash: true,
  i18n: { defaultLocale: 'es', locales: ['es'] },
  onBrokenLinks: 'throw',
  markdown: { format: 'detect', mermaid: true, hooks: { onBrokenMarkdownLinks: 'throw' } },
  presets: [['classic', {
    docs: { sidebarPath: require.resolve('./sidebars.json') },
    blog: false,
    theme: { customCss: require.resolve('./src/css/custom.css') }
  }]],
  themes: [
    '@docusaurus/theme-mermaid',
    ['@easyops-cn/docusaurus-search-local', {
      hashed: true,
      language: ['es', 'en'],
      indexBlog: false,
      highlightSearchTermsOnTargetPage: true
    }]
  ],
  themeConfig: {
    colorMode: { defaultMode: 'light', respectPrefersColorScheme: true },
    prism: { darkTheme: require('prism-react-renderer').themes.vsDark },
    mermaid: { theme: {light: 'neutral', dark: 'dark'} },
    navbar: {
      title: 'EduCentral',
      logo: { alt: '', src: 'img/educentral.jpg' },
      items: [
        { type: 'docSidebar', sidebarId: 'oficial', label: 'Documentación oficial', position: 'left' },
        { to: '/docs/arranque/', label: 'Arranque', position: 'left' },
        { to: '/docs/producto/', label: 'Producto', position: 'left' },
        { to: '/docs/ingenieria/', label: 'Ingeniería', position: 'left' },
        { to: '/docs/plan/', label: 'Plan de trabajo', position: 'left' },
        { to: '/docs/glosario/', label: 'Glosario', position: 'left' }
      ]
    }
  }
}
