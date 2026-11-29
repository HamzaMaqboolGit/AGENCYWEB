-- CreateTable
CREATE TABLE `users` (
    `id` VARCHAR(191) NOT NULL,
    `name` VARCHAR(191) NOT NULL,
    `email` VARCHAR(191) NOT NULL,
    `emailVerified` BOOLEAN NOT NULL DEFAULT false,
    `image` TEXT NULL,
    `twoFactorEnabled` BOOLEAN NOT NULL DEFAULT false,
    `disabled` BOOLEAN NOT NULL DEFAULT false,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    UNIQUE INDEX `users_email_key`(`email`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `sessions` (
    `id` VARCHAR(191) NOT NULL,
    `expiresAt` DATETIME(3) NOT NULL,
    `token` VARCHAR(191) NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `ipAddress` VARCHAR(191) NULL,
    `userAgent` TEXT NULL,
    `userId` VARCHAR(191) NOT NULL,

    UNIQUE INDEX `sessions_token_key`(`token`),
    INDEX `sessions_userId_expiresAt_idx`(`userId`, `expiresAt`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `accounts` (
    `id` VARCHAR(191) NOT NULL,
    `accountId` VARCHAR(191) NOT NULL,
    `providerId` VARCHAR(191) NOT NULL,
    `userId` VARCHAR(191) NOT NULL,
    `accessToken` TEXT NULL,
    `refreshToken` TEXT NULL,
    `idToken` TEXT NULL,
    `accessTokenExpiresAt` DATETIME(3) NULL,
    `refreshTokenExpiresAt` DATETIME(3) NULL,
    `scope` VARCHAR(191) NULL,
    `password` TEXT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `accounts_userId_idx`(`userId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `password_reset_tokens` (
    `id` VARCHAR(191) NOT NULL,
    `identifier` VARCHAR(191) NOT NULL,
    `value` TEXT NOT NULL,
    `expiresAt` DATETIME(3) NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `password_reset_tokens_identifier_idx`(`identifier`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `two_factors` (
    `verified` BOOLEAN NOT NULL DEFAULT false,
    `failedVerificationCount` INTEGER NOT NULL DEFAULT 0,
    `lockedUntil` DATETIME(3) NULL,
    `id` VARCHAR(191) NOT NULL,
    `secret` TEXT NOT NULL,
    `backupCodes` TEXT NOT NULL,
    `userId` VARCHAR(191) NOT NULL,

    INDEX `two_factors_userId_idx`(`userId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `rate_limits` (
    `id` VARCHAR(191) NOT NULL,
    `key` VARCHAR(191) NOT NULL,
    `count` INTEGER NOT NULL,
    `lastRequest` BIGINT NOT NULL,

    UNIQUE INDEX `rate_limits_key_key`(`key`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `roles` (
    `id` VARCHAR(191) NOT NULL,
    `name` VARCHAR(191) NOT NULL,

    UNIQUE INDEX `roles_name_key`(`name`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `permissions` (
    `id` VARCHAR(191) NOT NULL,
    `key` VARCHAR(191) NOT NULL,

    UNIQUE INDEX `permissions_key_key`(`key`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `role_permissions` (
    `roleId` VARCHAR(191) NOT NULL,
    `permissionId` VARCHAR(191) NOT NULL,

    PRIMARY KEY (`roleId`, `permissionId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `user_roles` (
    `userId` VARCHAR(191) NOT NULL,
    `roleId` VARCHAR(191) NOT NULL,

    PRIMARY KEY (`userId`, `roleId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `notifications` (
    `id` VARCHAR(191) NOT NULL,
    `type` VARCHAR(191) NOT NULL,
    `title` VARCHAR(191) NOT NULL,
    `description` TEXT NOT NULL,
    `href` VARCHAR(191) NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    INDEX `notifications_type_createdAt_idx`(`type`, `createdAt`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `notification_receipts` (
    `notificationId` VARCHAR(191) NOT NULL,
    `userId` VARCHAR(191) NOT NULL,
    `readAt` DATETIME(3) NULL,

    INDEX `notification_receipts_userId_readAt_idx`(`userId`, `readAt`),
    PRIMARY KEY (`notificationId`, `userId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `notification_preferences` (
    `userId` VARCHAR(191) NOT NULL,
    `data` JSON NOT NULL,
    `updatedAt` DATETIME(3) NOT NULL,

    PRIMARY KEY (`userId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `activity_logs` (
    `id` VARCHAR(191) NOT NULL,
    `userId` VARCHAR(191) NULL,
    `action` VARCHAR(191) NOT NULL,
    `entity` VARCHAR(191) NOT NULL,
    `entityId` VARCHAR(191) NULL,
    `description` VARCHAR(191) NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    INDEX `activity_logs_createdAt_idx`(`createdAt`),
    INDEX `activity_logs_entity_entityId_idx`(`entity`, `entityId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `pages` (
    `id` VARCHAR(191) NOT NULL,
    `title` VARCHAR(191) NOT NULL,
    `slug` VARCHAR(191) NOT NULL,
    `description` TEXT NULL,
    `status` VARCHAR(191) NOT NULL DEFAULT 'draft',
    `sortOrder` INTEGER NOT NULL DEFAULT 0,
    `data` JSON NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `deletedAt` DATETIME(3) NULL,

    UNIQUE INDEX `pages_slug_key`(`slug`),
    INDEX `pages_status_deletedAt_sortOrder_idx`(`status`, `deletedAt`, `sortOrder`),
    INDEX `pages_createdAt_idx`(`createdAt`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `page_sections` (
    `id` VARCHAR(191) NOT NULL,
    `title` VARCHAR(191) NOT NULL,
    `slug` VARCHAR(191) NOT NULL,
    `description` TEXT NULL,
    `status` VARCHAR(191) NOT NULL DEFAULT 'draft',
    `sortOrder` INTEGER NOT NULL DEFAULT 0,
    `data` JSON NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `deletedAt` DATETIME(3) NULL,
    `pageId` VARCHAR(191) NULL,

    UNIQUE INDEX `page_sections_slug_key`(`slug`),
    INDEX `page_sections_pageId_idx`(`pageId`),
    INDEX `page_sections_status_deletedAt_sortOrder_idx`(`status`, `deletedAt`, `sortOrder`),
    INDEX `page_sections_createdAt_idx`(`createdAt`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `portfolio_projects` (
    `id` VARCHAR(191) NOT NULL,
    `title` VARCHAR(191) NOT NULL,
    `slug` VARCHAR(191) NOT NULL,
    `description` TEXT NULL,
    `status` VARCHAR(191) NOT NULL DEFAULT 'draft',
    `sortOrder` INTEGER NOT NULL DEFAULT 0,
    `data` JSON NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `deletedAt` DATETIME(3) NULL,

    UNIQUE INDEX `portfolio_projects_slug_key`(`slug`),
    INDEX `portfolio_projects_status_deletedAt_sortOrder_idx`(`status`, `deletedAt`, `sortOrder`),
    INDEX `portfolio_projects_createdAt_idx`(`createdAt`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `portfolio_images` (
    `id` VARCHAR(191) NOT NULL,
    `title` VARCHAR(191) NOT NULL,
    `slug` VARCHAR(191) NOT NULL,
    `description` TEXT NULL,
    `status` VARCHAR(191) NOT NULL DEFAULT 'draft',
    `sortOrder` INTEGER NOT NULL DEFAULT 0,
    `data` JSON NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `deletedAt` DATETIME(3) NULL,
    `projectId` VARCHAR(191) NULL,

    UNIQUE INDEX `portfolio_images_slug_key`(`slug`),
    INDEX `portfolio_images_projectId_idx`(`projectId`),
    INDEX `portfolio_images_status_deletedAt_sortOrder_idx`(`status`, `deletedAt`, `sortOrder`),
    INDEX `portfolio_images_createdAt_idx`(`createdAt`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `services` (
    `id` VARCHAR(191) NOT NULL,
    `title` VARCHAR(191) NOT NULL,
    `slug` VARCHAR(191) NOT NULL,
    `description` TEXT NULL,
    `status` VARCHAR(191) NOT NULL DEFAULT 'draft',
    `sortOrder` INTEGER NOT NULL DEFAULT 0,
    `data` JSON NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `deletedAt` DATETIME(3) NULL,

    UNIQUE INDEX `services_slug_key`(`slug`),
    INDEX `services_status_deletedAt_sortOrder_idx`(`status`, `deletedAt`, `sortOrder`),
    INDEX `services_createdAt_idx`(`createdAt`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `blog_posts` (
    `id` VARCHAR(191) NOT NULL,
    `title` VARCHAR(191) NOT NULL,
    `slug` VARCHAR(191) NOT NULL,
    `description` TEXT NULL,
    `status` VARCHAR(191) NOT NULL DEFAULT 'draft',
    `sortOrder` INTEGER NOT NULL DEFAULT 0,
    `data` JSON NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `deletedAt` DATETIME(3) NULL,
    `categoryId` VARCHAR(191) NULL,

    UNIQUE INDEX `blog_posts_slug_key`(`slug`),
    INDEX `blog_posts_categoryId_idx`(`categoryId`),
    INDEX `blog_posts_status_deletedAt_sortOrder_idx`(`status`, `deletedAt`, `sortOrder`),
    INDEX `blog_posts_createdAt_idx`(`createdAt`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `blog_categories` (
    `id` VARCHAR(191) NOT NULL,
    `title` VARCHAR(191) NOT NULL,
    `slug` VARCHAR(191) NOT NULL,
    `description` TEXT NULL,
    `status` VARCHAR(191) NOT NULL DEFAULT 'draft',
    `sortOrder` INTEGER NOT NULL DEFAULT 0,
    `data` JSON NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `deletedAt` DATETIME(3) NULL,

    UNIQUE INDEX `blog_categories_slug_key`(`slug`),
    INDEX `blog_categories_status_deletedAt_sortOrder_idx`(`status`, `deletedAt`, `sortOrder`),
    INDEX `blog_categories_createdAt_idx`(`createdAt`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `testimonials` (
    `id` VARCHAR(191) NOT NULL,
    `title` VARCHAR(191) NOT NULL,
    `slug` VARCHAR(191) NOT NULL,
    `description` TEXT NULL,
    `status` VARCHAR(191) NOT NULL DEFAULT 'draft',
    `sortOrder` INTEGER NOT NULL DEFAULT 0,
    `data` JSON NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `deletedAt` DATETIME(3) NULL,

    UNIQUE INDEX `testimonials_slug_key`(`slug`),
    INDEX `testimonials_status_deletedAt_sortOrder_idx`(`status`, `deletedAt`, `sortOrder`),
    INDEX `testimonials_createdAt_idx`(`createdAt`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `team_members` (
    `id` VARCHAR(191) NOT NULL,
    `title` VARCHAR(191) NOT NULL,
    `slug` VARCHAR(191) NOT NULL,
    `description` TEXT NULL,
    `status` VARCHAR(191) NOT NULL DEFAULT 'draft',
    `sortOrder` INTEGER NOT NULL DEFAULT 0,
    `data` JSON NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `deletedAt` DATETIME(3) NULL,

    UNIQUE INDEX `team_members_slug_key`(`slug`),
    INDEX `team_members_status_deletedAt_sortOrder_idx`(`status`, `deletedAt`, `sortOrder`),
    INDEX `team_members_createdAt_idx`(`createdAt`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `careers` (
    `id` VARCHAR(191) NOT NULL,
    `title` VARCHAR(191) NOT NULL,
    `slug` VARCHAR(191) NOT NULL,
    `description` TEXT NULL,
    `status` VARCHAR(191) NOT NULL DEFAULT 'draft',
    `sortOrder` INTEGER NOT NULL DEFAULT 0,
    `data` JSON NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `deletedAt` DATETIME(3) NULL,

    UNIQUE INDEX `careers_slug_key`(`slug`),
    INDEX `careers_status_deletedAt_sortOrder_idx`(`status`, `deletedAt`, `sortOrder`),
    INDEX `careers_createdAt_idx`(`createdAt`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `faqs` (
    `id` VARCHAR(191) NOT NULL,
    `title` VARCHAR(191) NOT NULL,
    `slug` VARCHAR(191) NOT NULL,
    `description` TEXT NULL,
    `status` VARCHAR(191) NOT NULL DEFAULT 'draft',
    `sortOrder` INTEGER NOT NULL DEFAULT 0,
    `data` JSON NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `deletedAt` DATETIME(3) NULL,

    UNIQUE INDEX `faqs_slug_key`(`slug`),
    INDEX `faqs_status_deletedAt_sortOrder_idx`(`status`, `deletedAt`, `sortOrder`),
    INDEX `faqs_createdAt_idx`(`createdAt`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `media` (
    `id` VARCHAR(191) NOT NULL,
    `title` VARCHAR(191) NOT NULL,
    `slug` VARCHAR(191) NOT NULL,
    `description` TEXT NULL,
    `status` VARCHAR(191) NOT NULL DEFAULT 'draft',
    `sortOrder` INTEGER NOT NULL DEFAULT 0,
    `data` JSON NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `deletedAt` DATETIME(3) NULL,

    UNIQUE INDEX `media_slug_key`(`slug`),
    INDEX `media_status_deletedAt_sortOrder_idx`(`status`, `deletedAt`, `sortOrder`),
    INDEX `media_createdAt_idx`(`createdAt`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `contact_messages` (
    `id` VARCHAR(191) NOT NULL,
    `title` VARCHAR(191) NOT NULL,
    `slug` VARCHAR(191) NOT NULL,
    `description` TEXT NULL,
    `status` VARCHAR(191) NOT NULL DEFAULT 'draft',
    `sortOrder` INTEGER NOT NULL DEFAULT 0,
    `data` JSON NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `deletedAt` DATETIME(3) NULL,

    UNIQUE INDEX `contact_messages_slug_key`(`slug`),
    INDEX `contact_messages_status_deletedAt_sortOrder_idx`(`status`, `deletedAt`, `sortOrder`),
    INDEX `contact_messages_createdAt_idx`(`createdAt`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `booking_requests` (
    `id` VARCHAR(191) NOT NULL,
    `title` VARCHAR(191) NOT NULL,
    `slug` VARCHAR(191) NOT NULL,
    `description` TEXT NULL,
    `status` VARCHAR(191) NOT NULL DEFAULT 'draft',
    `sortOrder` INTEGER NOT NULL DEFAULT 0,
    `data` JSON NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `deletedAt` DATETIME(3) NULL,

    UNIQUE INDEX `booking_requests_slug_key`(`slug`),
    INDEX `booking_requests_status_deletedAt_sortOrder_idx`(`status`, `deletedAt`, `sortOrder`),
    INDEX `booking_requests_createdAt_idx`(`createdAt`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `clients` (
    `id` VARCHAR(191) NOT NULL,
    `title` VARCHAR(191) NOT NULL,
    `slug` VARCHAR(191) NOT NULL,
    `description` TEXT NULL,
    `status` VARCHAR(191) NOT NULL DEFAULT 'draft',
    `sortOrder` INTEGER NOT NULL DEFAULT 0,
    `data` JSON NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `deletedAt` DATETIME(3) NULL,

    UNIQUE INDEX `clients_slug_key`(`slug`),
    INDEX `clients_status_deletedAt_sortOrder_idx`(`status`, `deletedAt`, `sortOrder`),
    INDEX `clients_createdAt_idx`(`createdAt`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `newsletter_subscribers` (
    `id` VARCHAR(191) NOT NULL,
    `title` VARCHAR(191) NOT NULL,
    `slug` VARCHAR(191) NOT NULL,
    `description` TEXT NULL,
    `status` VARCHAR(191) NOT NULL DEFAULT 'draft',
    `sortOrder` INTEGER NOT NULL DEFAULT 0,
    `data` JSON NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `deletedAt` DATETIME(3) NULL,

    UNIQUE INDEX `newsletter_subscribers_slug_key`(`slug`),
    INDEX `newsletter_subscribers_status_deletedAt_sortOrder_idx`(`status`, `deletedAt`, `sortOrder`),
    INDEX `newsletter_subscribers_createdAt_idx`(`createdAt`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `site_settings` (
    `id` VARCHAR(191) NOT NULL,
    `title` VARCHAR(191) NOT NULL,
    `slug` VARCHAR(191) NOT NULL,
    `description` TEXT NULL,
    `status` VARCHAR(191) NOT NULL DEFAULT 'draft',
    `sortOrder` INTEGER NOT NULL DEFAULT 0,
    `data` JSON NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `deletedAt` DATETIME(3) NULL,

    UNIQUE INDEX `site_settings_slug_key`(`slug`),
    INDEX `site_settings_status_deletedAt_sortOrder_idx`(`status`, `deletedAt`, `sortOrder`),
    INDEX `site_settings_createdAt_idx`(`createdAt`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `navigation_items` (
    `id` VARCHAR(191) NOT NULL,
    `title` VARCHAR(191) NOT NULL,
    `slug` VARCHAR(191) NOT NULL,
    `description` TEXT NULL,
    `status` VARCHAR(191) NOT NULL DEFAULT 'draft',
    `sortOrder` INTEGER NOT NULL DEFAULT 0,
    `data` JSON NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `deletedAt` DATETIME(3) NULL,

    UNIQUE INDEX `navigation_items_slug_key`(`slug`),
    INDEX `navigation_items_status_deletedAt_sortOrder_idx`(`status`, `deletedAt`, `sortOrder`),
    INDEX `navigation_items_createdAt_idx`(`createdAt`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `locations` (
    `id` VARCHAR(191) NOT NULL,
    `title` VARCHAR(191) NOT NULL,
    `slug` VARCHAR(191) NOT NULL,
    `description` TEXT NULL,
    `status` VARCHAR(191) NOT NULL DEFAULT 'draft',
    `sortOrder` INTEGER NOT NULL DEFAULT 0,
    `data` JSON NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `deletedAt` DATETIME(3) NULL,

    UNIQUE INDEX `locations_slug_key`(`slug`),
    INDEX `locations_status_deletedAt_sortOrder_idx`(`status`, `deletedAt`, `sortOrder`),
    INDEX `locations_createdAt_idx`(`createdAt`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `enquiries` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(100) NOT NULL,
    `email` VARCHAR(254) NOT NULL,
    `service` VARCHAR(80) NOT NULL,
    `message` TEXT NOT NULL,
    `created_at` TIMESTAMP(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),

    INDEX `idx_enquiries_created`(`created_at`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `enquiry_limits` (
    `identity_hash` CHAR(64) NOT NULL,
    `window_start` TIMESTAMP(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
    `attempts` INTEGER UNSIGNED NOT NULL DEFAULT 0,

    PRIMARY KEY (`identity_hash`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `email_settings` (
    `id` VARCHAR(191) NOT NULL DEFAULT 'smtp',
    `data` JSON NOT NULL,
    `secret` TEXT NULL,
    `updatedAt` DATETIME(3) NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `email_templates` (
    `key` VARCHAR(191) NOT NULL,
    `subject` VARCHAR(191) NOT NULL,
    `body` TEXT NOT NULL,
    `updatedAt` DATETIME(3) NOT NULL,

    PRIMARY KEY (`key`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `inquiry_conversations` (
    `id` VARCHAR(191) NOT NULL,
    `inquiryId` VARCHAR(191) NOT NULL,
    `kind` VARCHAR(191) NOT NULL DEFAULT 'reply',
    `authorId` VARCHAR(191) NULL,
    `subject` VARCHAR(191) NOT NULL,
    `body` TEXT NOT NULL,
    `messageId` VARCHAR(191) NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    UNIQUE INDEX `inquiry_conversations_messageId_key`(`messageId`),
    INDEX `inquiry_conversations_inquiryId_createdAt_idx`(`inquiryId`, `createdAt`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `email_outbox` (
    `id` VARCHAR(191) NOT NULL,
    `key` VARCHAR(191) NOT NULL,
    `conversationId` VARCHAR(191) NULL,
    `recipient` VARCHAR(191) NOT NULL,
    `subject` VARCHAR(191) NOT NULL,
    `html` TEXT NOT NULL,
    `messageId` VARCHAR(191) NOT NULL,
    `inReplyTo` VARCHAR(191) NULL,
    `referenceHeaders` TEXT NULL,
    `template` VARCHAR(191) NULL,
    `status` VARCHAR(191) NOT NULL DEFAULT 'pending',
    `attempts` INTEGER NOT NULL DEFAULT 0,
    `lastError` VARCHAR(191) NULL,
    `acceptedAt` DATETIME(3) NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    UNIQUE INDEX `email_outbox_key_key`(`key`),
    UNIQUE INDEX `email_outbox_conversationId_key`(`conversationId`),
    UNIQUE INDEX `email_outbox_messageId_key`(`messageId`),
    INDEX `email_outbox_status_createdAt_idx`(`status`, `createdAt`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `email_delivery_logs` (
    `id` VARCHAR(191) NOT NULL,
    `outboxId` VARCHAR(191) NOT NULL,
    `status` VARCHAR(191) NOT NULL,
    `detail` VARCHAR(191) NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    INDEX `email_delivery_logs_outboxId_createdAt_idx`(`outboxId`, `createdAt`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `contact_submission_receipts` (
    `key` VARCHAR(191) NOT NULL,
    `reference` VARCHAR(191) NOT NULL,
    `inquiryId` VARCHAR(191) NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    UNIQUE INDEX `contact_submission_receipts_reference_key`(`reference`),
    UNIQUE INDEX `contact_submission_receipts_inquiryId_key`(`inquiryId`),
    PRIMARY KEY (`key`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `store_products` (
    `id` VARCHAR(191) NOT NULL,
    `title` VARCHAR(191) NOT NULL,
    `slug` VARCHAR(191) NOT NULL,
    `description` TEXT NULL,
    `status` VARCHAR(191) NOT NULL DEFAULT 'draft',
    `sortOrder` INTEGER NOT NULL DEFAULT 0,
    `data` JSON NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `deletedAt` DATETIME(3) NULL,

    UNIQUE INDEX `store_products_slug_key`(`slug`),
    INDEX `store_products_status_deletedAt_sortOrder_idx`(`status`, `deletedAt`, `sortOrder`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `store_categories` (
    `id` VARCHAR(191) NOT NULL,
    `title` VARCHAR(191) NOT NULL,
    `slug` VARCHAR(191) NOT NULL,
    `description` TEXT NULL,
    `status` VARCHAR(191) NOT NULL DEFAULT 'draft',
    `sortOrder` INTEGER NOT NULL DEFAULT 0,
    `data` JSON NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `deletedAt` DATETIME(3) NULL,

    UNIQUE INDEX `store_categories_slug_key`(`slug`),
    INDEX `store_categories_status_deletedAt_sortOrder_idx`(`status`, `deletedAt`, `sortOrder`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `store_coupons` (
    `id` VARCHAR(191) NOT NULL,
    `title` VARCHAR(191) NOT NULL,
    `slug` VARCHAR(191) NOT NULL,
    `description` TEXT NULL,
    `status` VARCHAR(191) NOT NULL DEFAULT 'draft',
    `sortOrder` INTEGER NOT NULL DEFAULT 0,
    `data` JSON NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `deletedAt` DATETIME(3) NULL,

    UNIQUE INDEX `store_coupons_slug_key`(`slug`),
    INDEX `store_coupons_status_deletedAt_sortOrder_idx`(`status`, `deletedAt`, `sortOrder`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `store_product_files` (
    `id` VARCHAR(191) NOT NULL,
    `productId` VARCHAR(191) NOT NULL,
    `storageKey` VARCHAR(191) NOT NULL,
    `name` VARCHAR(191) NOT NULL,
    `mime` VARCHAR(191) NOT NULL,
    `size` INTEGER NOT NULL,
    `version` VARCHAR(191) NOT NULL DEFAULT '1.0',
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `deletedAt` DATETIME(3) NULL,

    UNIQUE INDEX `store_product_files_storageKey_key`(`storageKey`),
    INDEX `store_product_files_productId_deletedAt_idx`(`productId`, `deletedAt`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `store_carts` (
    `id` VARCHAR(191) NOT NULL,
    `tokenHash` VARCHAR(191) NOT NULL,
    `userId` VARCHAR(191) NULL,
    `version` INTEGER NOT NULL DEFAULT 0,
    `coupon` VARCHAR(191) NULL,
    `expiresAt` DATETIME(3) NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    UNIQUE INDEX `store_carts_tokenHash_key`(`tokenHash`),
    INDEX `store_carts_expiresAt_idx`(`expiresAt`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `store_cart_items` (
    `id` VARCHAR(191) NOT NULL,
    `cartId` VARCHAR(191) NOT NULL,
    `productId` VARCHAR(191) NOT NULL,
    `package` VARCHAR(191) NOT NULL DEFAULT 'standard',
    `quantity` INTEGER NOT NULL DEFAULT 1,

    UNIQUE INDEX `store_cart_items_cartId_productId_package_key`(`cartId`, `productId`, `package`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `store_customers` (
    `id` VARCHAR(191) NOT NULL,
    `email` VARCHAR(191) NOT NULL,
    `name` VARCHAR(191) NOT NULL,
    `phone` VARCHAR(191) NULL,
    `country` VARCHAR(191) NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    UNIQUE INDEX `store_customers_email_key`(`email`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `store_orders` (
    `id` VARCHAR(191) NOT NULL,
    `reference` VARCHAR(191) NOT NULL,
    `requestKey` VARCHAR(191) NOT NULL,
    `cartId` VARCHAR(191) NOT NULL,
    `customerId` VARCHAR(191) NOT NULL,
    `accessHash` VARCHAR(191) NOT NULL,
    `currency` VARCHAR(191) NOT NULL,
    `subtotal` INTEGER NOT NULL,
    `discount` INTEGER NOT NULL DEFAULT 0,
    `tax` INTEGER NOT NULL DEFAULT 0,
    `total` INTEGER NOT NULL,
    `coupon` VARCHAR(191) NULL,
    `paymentStatus` VARCHAR(191) NOT NULL DEFAULT 'pending',
    `fulfillmentStatus` VARCHAR(191) NOT NULL DEFAULT 'pending',
    `stripeSessionId` VARCHAR(191) NULL,
    `stripePaymentId` VARCHAR(191) NULL,
    `billing` JSON NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    UNIQUE INDEX `store_orders_reference_key`(`reference`),
    UNIQUE INDEX `store_orders_requestKey_key`(`requestKey`),
    UNIQUE INDEX `store_orders_accessHash_key`(`accessHash`),
    UNIQUE INDEX `store_orders_stripeSessionId_key`(`stripeSessionId`),
    UNIQUE INDEX `store_orders_stripePaymentId_key`(`stripePaymentId`),
    INDEX `store_orders_paymentStatus_createdAt_idx`(`paymentStatus`, `createdAt`),
    INDEX `store_orders_customerId_createdAt_idx`(`customerId`, `createdAt`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `store_order_items` (
    `id` VARCHAR(191) NOT NULL,
    `orderId` VARCHAR(191) NOT NULL,
    `productId` VARCHAR(191) NOT NULL,
    `title` VARCHAR(191) NOT NULL,
    `kind` VARCHAR(191) NOT NULL,
    `package` VARCHAR(191) NOT NULL,
    `unitAmount` INTEGER NOT NULL,
    `quantity` INTEGER NOT NULL,
    `snapshot` JSON NOT NULL,
    `serviceStatus` VARCHAR(191) NOT NULL DEFAULT 'pending',
    `requirements` TEXT NULL,
    `notes` TEXT NULL,

    INDEX `store_order_items_orderId_idx`(`orderId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `store_download_entitlements` (
    `id` VARCHAR(191) NOT NULL,
    `itemId` VARCHAR(191) NOT NULL,
    `fileId` VARCHAR(191) NOT NULL,
    `tokenHash` VARCHAR(191) NOT NULL,
    `expiresAt` DATETIME(3) NOT NULL,
    `maximum` INTEGER NOT NULL DEFAULT 5,
    `used` INTEGER NOT NULL DEFAULT 0,
    `revokedAt` DATETIME(3) NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    UNIQUE INDEX `store_download_entitlements_tokenHash_key`(`tokenHash`),
    INDEX `store_download_entitlements_expiresAt_idx`(`expiresAt`),
    UNIQUE INDEX `store_download_entitlements_itemId_fileId_key`(`itemId`, `fileId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `store_download_events` (
    `id` VARCHAR(191) NOT NULL,
    `entitlementId` VARCHAR(191) NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    INDEX `store_download_events_createdAt_idx`(`createdAt`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `store_order_events` (
    `id` VARCHAR(191) NOT NULL,
    `orderId` VARCHAR(191) NOT NULL,
    `action` VARCHAR(191) NOT NULL,
    `description` VARCHAR(191) NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    INDEX `store_order_events_orderId_createdAt_idx`(`orderId`, `createdAt`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `store_webhook_events` (
    `id` VARCHAR(191) NOT NULL,
    `type` VARCHAR(191) NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `store_refunds` (
    `id` VARCHAR(191) NOT NULL,
    `orderId` VARCHAR(191) NOT NULL,
    `requestKey` VARCHAR(191) NOT NULL,
    `providerId` VARCHAR(191) NULL,
    `amount` INTEGER NOT NULL,
    `currency` VARCHAR(191) NOT NULL,
    `status` VARCHAR(191) NOT NULL DEFAULT 'pending',
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    UNIQUE INDEX `store_refunds_requestKey_key`(`requestKey`),
    UNIQUE INDEX `store_refunds_providerId_key`(`providerId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `integration_settings` (
    `id` VARCHAR(191) NOT NULL,
    `data` JSON NOT NULL,
    `secret` TEXT NULL,
    `updatedAt` DATETIME(3) NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `passkeys` (
    `id` VARCHAR(191) NOT NULL,
    `name` VARCHAR(100) NULL,
    `publicKey` TEXT NOT NULL,
    `userId` VARCHAR(191) NOT NULL,
    `credentialID` VARCHAR(512) NOT NULL,
    `counter` INTEGER NOT NULL,
    `deviceType` VARCHAR(191) NOT NULL,
    `backedUp` BOOLEAN NOT NULL,
    `transports` VARCHAR(191) NULL,
    `createdAt` DATETIME(3) NULL,
    `aaguid` VARCHAR(191) NULL,

    UNIQUE INDEX `passkeys_credentialID_key`(`credentialID`),
    INDEX `passkeys_userId_idx`(`userId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- AddForeignKey
ALTER TABLE `sessions` ADD CONSTRAINT `sessions_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `accounts` ADD CONSTRAINT `accounts_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `two_factors` ADD CONSTRAINT `two_factors_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `role_permissions` ADD CONSTRAINT `role_permissions_roleId_fkey` FOREIGN KEY (`roleId`) REFERENCES `roles`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `role_permissions` ADD CONSTRAINT `role_permissions_permissionId_fkey` FOREIGN KEY (`permissionId`) REFERENCES `permissions`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `user_roles` ADD CONSTRAINT `user_roles_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `user_roles` ADD CONSTRAINT `user_roles_roleId_fkey` FOREIGN KEY (`roleId`) REFERENCES `roles`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `notification_receipts` ADD CONSTRAINT `notification_receipts_notificationId_fkey` FOREIGN KEY (`notificationId`) REFERENCES `notifications`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `notification_receipts` ADD CONSTRAINT `notification_receipts_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `notification_preferences` ADD CONSTRAINT `notification_preferences_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `activity_logs` ADD CONSTRAINT `activity_logs_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `page_sections` ADD CONSTRAINT `page_sections_pageId_fkey` FOREIGN KEY (`pageId`) REFERENCES `pages`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `portfolio_images` ADD CONSTRAINT `portfolio_images_projectId_fkey` FOREIGN KEY (`projectId`) REFERENCES `portfolio_projects`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `blog_posts` ADD CONSTRAINT `blog_posts_categoryId_fkey` FOREIGN KEY (`categoryId`) REFERENCES `blog_categories`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `inquiry_conversations` ADD CONSTRAINT `inquiry_conversations_inquiryId_fkey` FOREIGN KEY (`inquiryId`) REFERENCES `contact_messages`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `email_outbox` ADD CONSTRAINT `email_outbox_conversationId_fkey` FOREIGN KEY (`conversationId`) REFERENCES `inquiry_conversations`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `email_delivery_logs` ADD CONSTRAINT `email_delivery_logs_outboxId_fkey` FOREIGN KEY (`outboxId`) REFERENCES `email_outbox`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `contact_submission_receipts` ADD CONSTRAINT `contact_submission_receipts_inquiryId_fkey` FOREIGN KEY (`inquiryId`) REFERENCES `contact_messages`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `store_product_files` ADD CONSTRAINT `store_product_files_productId_fkey` FOREIGN KEY (`productId`) REFERENCES `store_products`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `store_cart_items` ADD CONSTRAINT `store_cart_items_cartId_fkey` FOREIGN KEY (`cartId`) REFERENCES `store_carts`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `store_cart_items` ADD CONSTRAINT `store_cart_items_productId_fkey` FOREIGN KEY (`productId`) REFERENCES `store_products`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `store_orders` ADD CONSTRAINT `store_orders_cartId_fkey` FOREIGN KEY (`cartId`) REFERENCES `store_carts`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `store_orders` ADD CONSTRAINT `store_orders_customerId_fkey` FOREIGN KEY (`customerId`) REFERENCES `store_customers`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `store_order_items` ADD CONSTRAINT `store_order_items_orderId_fkey` FOREIGN KEY (`orderId`) REFERENCES `store_orders`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `store_order_items` ADD CONSTRAINT `store_order_items_productId_fkey` FOREIGN KEY (`productId`) REFERENCES `store_products`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `store_download_entitlements` ADD CONSTRAINT `store_download_entitlements_itemId_fkey` FOREIGN KEY (`itemId`) REFERENCES `store_order_items`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `store_download_entitlements` ADD CONSTRAINT `store_download_entitlements_fileId_fkey` FOREIGN KEY (`fileId`) REFERENCES `store_product_files`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `store_download_events` ADD CONSTRAINT `store_download_events_entitlementId_fkey` FOREIGN KEY (`entitlementId`) REFERENCES `store_download_entitlements`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `store_order_events` ADD CONSTRAINT `store_order_events_orderId_fkey` FOREIGN KEY (`orderId`) REFERENCES `store_orders`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `store_refunds` ADD CONSTRAINT `store_refunds_orderId_fkey` FOREIGN KEY (`orderId`) REFERENCES `store_orders`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `passkeys` ADD CONSTRAINT `passkeys_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;


-- Idempotent OneDot Technologies content seed. No passwords or credentials are included.
SET NAMES utf8mb4;
START TRANSACTION;
INSERT INTO `pages` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('pages_home','We Transform Ideas Into Stunning Websites','home','Elevate your online presence with thoughtful design, seamless experiences and carefully crafted development.','published',0,'{"body":""}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `pages` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('pages_services','Services designed around your next chapter.','services','Strategy, identity, design and development.','published',1,'{"body":""}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `pages` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('pages_portfolio','High-quality work. Thoughtfully delivered.','portfolio','Explore original design concepts, made with intention.','published',2,'{"body":""}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `pages` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('pages_about','Designing online encounters that motivate.','about','Independent thinking. Considered design.','published',3,'{"body":""}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `pages` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('pages_team','Different perspectives. One direction.','team','Brand thinkers, digital designers and developers.','published',4,'{"body":""}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `pages` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('pages_careers','Make room for your next chapter.','careers','Expressions of interest for future collaboration.','published',5,'{"body":""}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `pages` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('pages_blog','Read our articles & publications.','blog','Notes on design, strategy and digital craft.','published',6,'{"body":""}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `pages` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('pages_pricing','The right scope. A clear proposal.','pricing','Tailored engagements, agreed upfront.','published',7,'{"body":""}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `pages` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('pages_contact','Let’s make something matter.','contact','Tell us about your next idea.','published',8,'{"body":""}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `pages` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('pages_privacy','Your privacy matters.','privacy','How this website handles your information.','published',9,'{"body":""}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `pages` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('pages_terms','A few ground rules.','terms','Information about using this website.','published',10,'{"body":""}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `portfolio_projects` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('portfolio_projects_forma','Forma','forma','Brand & digital','published',0,'{"category":"Brand & digital","year":2026,"image":"/art/project-0.svg","body":"<p>Brand & digital</p>","gallery":[],"featured":true}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `portfolio_projects` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('portfolio_projects_arc','Arc Objects','arc','E-commerce','published',1,'{"category":"E-commerce","year":2026,"image":"/art/project-1.svg","body":"<p>E-commerce</p>","gallery":[],"featured":true}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `portfolio_projects` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('portfolio_projects_meridian','Meridian','meridian','Strategy & web design','published',2,'{"category":"Strategy & web design","year":2026,"image":"/art/project-2.svg","body":"<p>Strategy & web design</p>","gallery":[],"featured":false}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `portfolio_projects` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('portfolio_projects_volume','Volume','volume','Product design','published',3,'{"category":"Product design","year":2026,"image":"/art/project-3.svg","body":"<p>Product design</p>","gallery":[],"featured":false}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `portfolio_projects` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('portfolio_projects_northline','Northline','northline','Visual identity','published',4,'{"category":"Visual identity","year":2026,"image":"/art/project-4.svg","body":"<p>Visual identity</p>","gallery":[],"featured":false}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `portfolio_projects` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('portfolio_projects_still','Still','still','Web development','published',5,'{"category":"Web development","year":2026,"image":"/art/project-5.svg","body":"<p>Web development</p>","gallery":[],"featured":false}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `services` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('services_brand_design','Brand design','brand-design','A distinctive foundation for everything you do. Identity systems, art direction and guidelines that keep your brand unmistakably yours.','published',0,'{"body":"<p>A distinctive foundation for everything you do. Identity systems, art direction and guidelines that keep your brand unmistakably yours.</p>","image":"/art/project-0.svg"}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `services` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('services_product_design','Product design','product-design','Thoughtful interfaces that make complex things feel simple. From the first user journey to the smallest interaction.','published',1,'{"body":"<p>Thoughtful interfaces that make complex things feel simple. From the first user journey to the smallest interaction.</p>","image":"/art/project-1.svg"}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `services` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('services_ux_design_strategy','UX design & strategy','ux-design-strategy','Research, structure and a clear point of view. We connect what your audience needs with what your business wants to achieve.','published',2,'{"body":"<p>Research, structure and a clear point of view. We connect what your audience needs with what your business wants to achieve.</p>","image":"/art/project-2.svg"}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `services` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('services_development','Development','development','Fast, accessible websites built with care. Responsive experiences with clean foundations that are ready to grow.','published',3,'{"body":"<p>Fast, accessible websites built with care. Responsive experiences with clean foundations that are ready to grow.</p>","image":"/art/project-3.svg"}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `blog_posts` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('blog_posts_a_portfolio_with_','A portfolio with purpose: let your work do the talking','a-portfolio-with-purpose','A practical approach to choosing your work, telling its story, and making every detail count.','published',0,'{"category":"Design thinking","body":"<p>A practical approach to choosing your work, telling its story, and making every detail count.</p>","image":"/art/project-0.svg","featured":true,"publishedAt":"2026-11-29 00:00:00"}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `blog_posts` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('blog_posts_designing_a_bette','Designing a landing page that earns attention','designing-a-better-landing-page','Clarity, hierarchy and a meaningful next step.','published',1,'{"category":"Web design","body":"<p>Clarity, hierarchy and a meaningful next step.</p>","image":"/art/project-1.svg","featured":false,"publishedAt":"2026-11-29 00:00:00"}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `blog_posts` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('blog_posts_the_details_that_','The small details that make a digital experience','the-details-that-matter','Why performance and accessibility belong in the design process.','published',2,'{"category":"Development","body":"<p>Why performance and accessibility belong in the design process.</p>","image":"/art/project-2.svg","featured":false,"publishedAt":"2026-11-29 00:00:00"}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `blog_posts` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('blog_posts_building_a_lastin','Building a brand with room to grow','building-a-lasting-brand','Create a system, not just a collection of assets.','published',3,'{"category":"Brand strategy","body":"<p>Create a system, not just a collection of assets.</p>","image":"/art/project-3.svg","featured":false,"publishedAt":"2026-11-29 00:00:00"}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `faqs` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('faqs_faq_1','What services do you offer?','faq-1','','published',0,'{"answer":"Brand identity, digital strategy, UX and product design, and custom website development. We can shape a complete engagement or help with a specific part of your project.","category":"General"}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `faqs` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('faqs_faq_2','How long does a project take?','faq-2','','published',1,'{"answer":"The schedule depends on scope, content and feedback. After an initial conversation, you receive a proposed timeline with clear milestones before work begins.","category":"General"}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `faqs` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('faqs_faq_3','Do you create custom designs or use templates?','faq-3','','published',2,'{"answer":"We design around your audience and your goals. Any third-party components or licensed resources are discussed and documented as part of the project.","category":"General"}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `faqs` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('faqs_faq_4','What do you need to get started?','faq-4','','published',3,'{"answer":"Tell us about your business, your audience, your goals and your preferred timing. Existing brand assets and examples you like are useful, but a finished brief is not required.","category":"General"}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `page_sections` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('page_sections_hero','We Transform Ideas Into Stunning Websites','hero','Elevate your online presence with thoughtful design, seamless user experiences, and carefully crafted development.','published',0,'{"kind":"hero","ctaLabel":"Book a call","ctaUrl":"/contact"}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `page_sections` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('page_sections_gallery','Selected design explorations','gallery','','published',1,'{"kind":"gallery","items":[{"title":"Forma","image":"/art/device-0.svg","url":"/portfolio/forma"},{"title":"Arc Objects","image":"/art/device-1.svg","url":"/portfolio/arc"},{"title":"Meridian","image":"/art/device-2.svg","url":"/portfolio/meridian"},{"title":"Volume","image":"/art/device-3.svg","url":"/portfolio/volume"},{"title":"Meridian","image":"/art/device-4.svg","url":"/portfolio/meridian"},{"title":"Volume","image":"/art/device-5.svg","url":"/portfolio/volume"},{"title":"Northline","image":"/art/device-6.svg","url":"/portfolio/northline"},{"title":"Still","image":"/art/device-7.svg","url":"/portfolio/still"}]}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `page_sections` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('page_sections_about','Designing Online Encounters That Motivate','about','A considered eye and a curious mind. We connect your ambition with thoughtful design to create digital experiences with a clear sense of purpose.','published',2,'{"kind":"about","body":"From the first conversation to the final detail, collaboration is at the heart of our process.","image":"/team.jpg","ctaLabel":"More info","ctaUrl":"/about"}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `page_sections` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('page_sections_portfolio','High-quality work delivered thoughtfully.','portfolio','Explore original, self-initiated design concepts, made with intention.','published',3,'{"kind":"portfolio"}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `page_sections` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('page_sections_services','Services designed to empower your digital presence.','services','A connected approach to strategy, identity, design and development.','published',4,'{"kind":"services"}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `page_sections` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('page_sections_testimonials','Good work starts with good relationships.','testimonials','Verified client feedback will appear here with permission.','published',5,'{"kind":"testimonials"}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `page_sections` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('page_sections_blog','Read our articles & publications.','blog','Ideas and observations at the meeting point of strategy, design and digital craft.','published',6,'{"kind":"blog"}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `page_sections` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('page_sections_faq','Frequently asked questions.','faq','Still curious? Start a conversation.','published',7,'{"kind":"faq"}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `page_sections` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('page_sections_cta','Ready to elevate your digital presence?','cta','A bold idea. A fresh perspective. A digital experience that feels entirely yours.','published',8,'{"kind":"cta","ctaLabel":"Book a call","ctaUrl":"/contact"}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `site_settings` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('site_settings_general','OneDot Technologies settings','general','','published',0,'{"agencyName":"OneDot Technologies","email":"","phone":"","bookingUrl":"/contact","ctaLabel":"Book a call","socialLinks":[]}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `site_settings` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('site_settings_footer','Footer','footer','','published',0,'{"copyright":"OneDot Technologies. All rights reserved.","tagline":"Independent minds. Considered digital craft.","socialLinks":[]}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `site_settings` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('site_settings_seo','Default SEO','seo','','published',0,'{"seoTitle":"OneDot Technologies — Design & development","seoDescription":"Thoughtful design, distinctive brands and digital experiences."}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `navigation_items` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('navigation_items_services','Services','services','','published',0,'{"url":"/services","placement":"header"}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `navigation_items` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('navigation_items_portfolio','Portfolio','portfolio','','published',1,'{"url":"/portfolio","placement":"header"}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `navigation_items` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('navigation_items_about','About','about','','published',2,'{"url":"/about","placement":"header"}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `navigation_items` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('navigation_items_blog','Blog','blog','','published',3,'{"url":"/blog","placement":"header"}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `navigation_items` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('navigation_items_pricing','Pricing','pricing','','published',4,'{"url":"/pricing","placement":"header"}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT INTO `navigation_items` (id,title,slug,description,status,sortOrder,data,createdAt,updatedAt,deletedAt) VALUES ('navigation_items_contact','Contact','contact','','published',5,'{"url":"/contact","placement":"header"}','2026-11-29 00:00:00','2026-11-29 00:00:00',NULL) ON DUPLICATE KEY UPDATE title=VALUES(title),description=VALUES(description),status='published',sortOrder=VALUES(sortOrder),data=VALUES(data),deletedAt=NULL;
INSERT IGNORE INTO roles (id,name) VALUES ('role_Super_Admin','Super Admin');
INSERT IGNORE INTO roles (id,name) VALUES ('role_Admin','Admin');
INSERT IGNORE INTO roles (id,name) VALUES ('role_Editor','Editor');
INSERT IGNORE INTO roles (id,name) VALUES ('role_Viewer','Viewer');
COMMIT;
