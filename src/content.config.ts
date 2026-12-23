import { defineCollection } from 'astro:content';
import { z } from 'astro/zod';
import { docsLoader } from '@astrojs/starlight/loaders';
import { docsSchema } from '@astrojs/starlight/schema';

export const collections = {
  docs: defineCollection({
    loader: docsLoader(),
    schema: docsSchema({
      extend: z.object({
        // Lessons need all four; scripts/check.mjs enforces that.
        summary: z.array(z.string()).optional(),
        minutes: z.number().optional(),
        objectives: z.array(z.string()).optional(),
        sources: z.array(z.string()).optional(),
      }),
    }),
  }),
};
