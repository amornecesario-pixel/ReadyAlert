export const USER_ROLES = ['host', 'leader', 'volunteer'] as const;

export type UserRole = (typeof USER_ROLES)[number];

export const GROUP_MEMBER_ROLES = ['leader', 'member'] as const;

export type GroupMemberRole = (typeof GROUP_MEMBER_ROLES)[number];
