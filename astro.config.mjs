import { defineConfig } from 'astro/config';
import starlight from '@astrojs/starlight';

export default defineConfig({
  site: 'https://hrsather.github.io',
  base: '/learnml',
  integrations: [
    starlight({
      title: 'learnml',
      components: {
        ThemeProvider: './src/components/Empty.astro',
        ThemeSelect: './src/components/Empty.astro',
        PageTitle: './src/components/PageTitle.astro',
        MarkdownContent: './src/components/MarkdownContent.astro',
      },
      expressiveCode: { themes: ['night-owl'] },
      head: [
        { tag: 'meta', attrs: { name: 'theme-color', content: '#17181c' } },
        { tag: 'link', attrs: { rel: 'manifest', href: '/learnml/site.webmanifest' } },
        { tag: 'link', attrs: { rel: 'apple-touch-icon', href: '/learnml/icon-180.png' } },
      ],
      customCss: ['./src/styles.css'],
      sidebar: [
        { label: 'Lessons', items: [{ autogenerate: { directory: 'lessons' } }] },
        { label: 'Mixed quiz', link: '/practice/' },
        { label: 'Progress', link: '/progress/' },
        { label: 'Exam map', link: '/map/' },
        { label: 'Sources', link: '/sources/' },
      ],
    }),
  ],
});
