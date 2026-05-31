CREATE TABLE `weddings` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`slug` text NOT NULL,
	`bride_name` text NOT NULL,
	`groom_name` text NOT NULL,
	`story` text NOT NULL,
	`date` text NOT NULL,
	`venue` text NOT NULL,
	`is_premium` integer DEFAULT false,
	`created_at` text DEFAULT '2026-05-31T22:39:49.109Z'
);
--> statement-breakpoint
CREATE UNIQUE INDEX `weddings_slug_unique` ON `weddings` (`slug`);