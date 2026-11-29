import mysql from "mysql2/promise";
import { PrismaClient } from "@prisma/client";

try {
  if (process.env.NODE_ENV !== "production") process.loadEnvFile(".env.local");
} catch {}

const url = process.env.DATABASE_URL;
if (!url) throw new Error("DATABASE_URL is not configured");
const parsed = new URL(url);
if (parsed.protocol !== "mysql:") throw new Error("DATABASE_URL must use mysql://");
const effective = {
  host: parsed.hostname,
  port: Number(parsed.port || 3306),
  user: decodeURIComponent(parsed.username),
  database: decodeURIComponent(parsed.pathname.slice(1)),
};
const label = `${effective.user}@${effective.host}:${effective.port}/${effective.database}`;
console.log(`Checking MySQL: ${label}`);

let mysqlConnection;
try {
  mysqlConnection = await mysql.createConnection({
    host: effective.host,
    port: effective.port,
    user: effective.user,
    password: decodeURIComponent(parsed.password),
    database: effective.database,
    connectTimeout: 8000,
  });
  const [rows] = await mysqlConnection.query("SELECT 1 AS ok");
  console.log("mysql2 SELECT 1:", rows[0]?.ok === 1 ? "PASS" : "FAIL");
} catch (error) {
  console.error("mysql2: FAIL", `code=${error.code || "unknown"}`, `errno=${error.errno || "unknown"}`, error.message);
  process.exitCode = 1;
} finally {
  await mysqlConnection?.end().catch(() => {});
}

const prisma = new PrismaClient();
try {
  const result = await prisma.$queryRawUnsafe("SELECT 1 AS ok");
  console.log("Prisma SELECT 1:", result[0]?.ok === 1 ? "PASS" : "FAIL");
} catch (error) {
  console.error("Prisma: FAIL", `code=${error.errorCode || error.code || "unknown"}`, error.message);
  process.exitCode = 1;
} finally {
  await prisma.$disconnect();
}

if (process.exitCode) process.exit(process.exitCode);
