import { sql } from 'drizzle-orm';

import { env } from './config/env.js';
import { db } from './db/index.js';

const start = async (): Promise<void> => {
  await db.execute(sql`select 1`);
  console.log(`ReadyAlert backend database connection is healthy (${env.nodeEnv}).`);
};

start().catch((error: unknown) => {
  console.error('ReadyAlert backend failed to start.', error);
  process.exitCode = 1;
});
