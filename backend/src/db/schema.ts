import {
  boolean,
  index,
  real,
  pgEnum,
  pgTable,
  primaryKey,
  text,
  timestamp,
  uniqueIndex,
  uuid,
  varchar,
} from 'drizzle-orm/pg-core';

export const userRoleEnum = pgEnum('user_role', ['host', 'leader', 'volunteer']);
export const accountStatusEnum = pgEnum('account_status', ['active', 'inactive', 'suspended']);
export const membershipRoleEnum = pgEnum('membership_role', ['leader', 'member']);
export const membershipStatusEnum = pgEnum('membership_status', ['invited', 'active', 'removed']);
export const alertLevelEnum = pgEnum('alert_level', ['green', 'yellow', 'red']);
export const alertStatusEnum = pgEnum('alert_status', ['active', 'resolved', 'cancelled']);
export const responseStatusEnum = pgEnum('response_status', [
  'unseen',
  'acknowledged',
  'safe',
  'need_help',
]);

const timestamps = {
  createdAt: timestamp('created_at', { withTimezone: true }).defaultNow().notNull(),
  updatedAt: timestamp('updated_at', { withTimezone: true }).defaultNow().notNull(),
};

export const users = pgTable(
  'users',
  {
    id: uuid('id').defaultRandom().primaryKey(),
    email: varchar('email', { length: 320 }).notNull(),
    passwordHash: text('password_hash').notNull(),
    firstName: varchar('first_name', { length: 100 }).notNull(),
    lastName: varchar('last_name', { length: 100 }).notNull(),
    phoneNumber: varchar('phone_number', { length: 30 }),
    avatarUrl: text('avatar_url'),
    role: userRoleEnum('role').default('volunteer').notNull(),
    status: accountStatusEnum('status').default('active').notNull(),
    lastLoginAt: timestamp('last_login_at', { withTimezone: true }),
    ...timestamps,
  },
  (table) => [
    uniqueIndex('users_email_unique').on(table.email),
    index('users_role_idx').on(table.role),
    index('users_status_idx').on(table.status),
  ],
);

export const groups = pgTable(
  'groups',
  {
    id: uuid('id').defaultRandom().primaryKey(),
    name: varchar('name', { length: 150 }).notNull(),
    description: text('description'),
    hostId: uuid('host_id')
      .notNull()
      .references(() => users.id, { onDelete: 'restrict' }),
    isActive: boolean('is_active').default(true).notNull(),
    ...timestamps,
  },
  (table) => [index('groups_host_id_idx').on(table.hostId)],
);

export const groupMembers = pgTable(
  'group_members',
  {
    groupId: uuid('group_id')
      .notNull()
      .references(() => groups.id, { onDelete: 'cascade' }),
    userId: uuid('user_id')
      .notNull()
      .references(() => users.id, { onDelete: 'cascade' }),
    membershipRole: membershipRoleEnum('membership_role').notNull(),
    status: membershipStatusEnum('status').default('active').notNull(),
    joinedAt: timestamp('joined_at', { withTimezone: true }).defaultNow().notNull(),
    updatedAt: timestamp('updated_at', { withTimezone: true }).defaultNow().notNull(),
  },
  (table) => [
    primaryKey({ columns: [table.groupId, table.userId] }),
    index('group_members_user_id_idx').on(table.userId),
    index('group_members_role_idx').on(table.groupId, table.membershipRole),
  ],
);

export const alerts = pgTable(
  'alerts',
  {
    id: uuid('id').defaultRandom().primaryKey(),
    groupId: uuid('group_id')
      .notNull()
      .references(() => groups.id, { onDelete: 'cascade' }),
    createdById: uuid('created_by_id')
      .notNull()
      .references(() => users.id, { onDelete: 'restrict' }),
    level: alertLevelEnum('level').notNull(),
    status: alertStatusEnum('status').default('active').notNull(),
    title: varchar('title', { length: 180 }).notNull(),
    message: text('message').notNull(),
    locationLabel: varchar('location_label', { length: 255 }),
    magnitude: real('magnitude'),
    resolvedAt: timestamp('resolved_at', { withTimezone: true }),
    ...timestamps,
  },
  (table) => [
    index('alerts_group_created_at_idx').on(table.groupId, table.createdAt),
    index('alerts_status_idx').on(table.status),
  ],
);

export const alertResponses = pgTable(
  'alert_responses',
  {
    alertId: uuid('alert_id')
      .notNull()
      .references(() => alerts.id, { onDelete: 'cascade' }),
    userId: uuid('user_id')
      .notNull()
      .references(() => users.id, { onDelete: 'cascade' }),
    status: responseStatusEnum('status').default('unseen').notNull(),
    deliveredAt: timestamp('delivered_at', { withTimezone: true }),
    respondedAt: timestamp('responded_at', { withTimezone: true }),
    note: text('note'),
  },
  (table) => [
    primaryKey({ columns: [table.alertId, table.userId] }),
    index('alert_responses_user_status_idx').on(table.userId, table.status),
  ],
);

export const auditLogs = pgTable(
  'audit_logs',
  {
    id: uuid('id').defaultRandom().primaryKey(),
    actorId: uuid('actor_id').references(() => users.id, { onDelete: 'set null' }),
    action: varchar('action', { length: 100 }).notNull(),
    resourceType: varchar('resource_type', { length: 80 }).notNull(),
    resourceId: uuid('resource_id'),
    metadata: text('metadata'),
    createdAt: timestamp('created_at', { withTimezone: true }).defaultNow().notNull(),
  },
  (table) => [
    index('audit_logs_actor_id_idx').on(table.actorId),
    index('audit_logs_resource_idx').on(table.resourceType, table.resourceId),
    index('audit_logs_created_at_idx').on(table.createdAt),
  ],
);

export type User = typeof users.$inferSelect;
export type NewUser = typeof users.$inferInsert;
export type Group = typeof groups.$inferSelect;
export type NewGroup = typeof groups.$inferInsert;
export type GroupMember = typeof groupMembers.$inferSelect;
export type Alert = typeof alerts.$inferSelect;
export type NewAlert = typeof alerts.$inferInsert;
export type AlertResponse = typeof alertResponses.$inferSelect;
