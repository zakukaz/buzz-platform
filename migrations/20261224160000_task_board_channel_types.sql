-- Add task and board channel types for structured work channels.
--
-- Task channels display issues in a list view; board channels display them
-- in a kanban/sorted view. Like system and group channels, they stay hidden
-- from clients that do not ask for them: LEGACY_CHANNEL_TYPES is not
-- extended, so only filters with #t:["task"] or #t:["board"] see them.
--
-- Additive. Do not roll the relay back past this change while task or board
-- channels exist: an older relay cannot read these values.
SET LOCAL lock_timeout = '5s';
ALTER TYPE channel_type ADD VALUE IF NOT EXISTS 'task';
ALTER TYPE channel_type ADD VALUE IF NOT EXISTS 'board';
