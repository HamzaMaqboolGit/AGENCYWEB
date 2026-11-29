import { PrismaClient } from "@prisma/client";

const prisma = new PrismaClient();

try {
  const rows = await prisma.$queryRaw<Array<{ TABLE_NAME: string }>>`
    SELECT TABLE_NAME
    FROM information_schema.tables
    WHERE table_schema = DATABASE()
    ORDER BY TABLE_NAME
  `;
  const names = new Set(rows.map((row) => row.TABLE_NAME));
  const required = ["pages", "site_settings", "faqs", "services", "users"];
  const missing = required.filter((name) => !names.has(name));
  if (missing.length) {
    console.error(`Missing required tables: ${missing.join(", ")}`);
    process.exitCode = 1;
  } else {
    console.log(`Database schema verified (${rows.length} tables).`);
  }
} finally {
  await prisma.$disconnect();
}
