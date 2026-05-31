import { sqliteTable, text, integer } from 'drizzle-orm/sqlite-core';

export const weddings = sqliteTable('weddings', {
  id: integer('id').primaryKey({ autoIncrement: true }),
  slug: text('slug').unique().notNull(),
  brideName: text('bride_name').notNull(),
  groomName: text('groom_name').notNull(),
  story: text('story').notNull(),
  date: text('date').notNull(),
  venue: text('venue').notNull(),
  isPremium: integer('is_premium', { mode: 'boolean' }).default(false),
  createdAt: text('created_at').default(new Date().toISOString()),
});