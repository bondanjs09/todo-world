import { runMigrations } from "../database/migrator";

export default defineNitroPlugin(() => {
  console.log("Starting database migration...");

  runMigrations();

  console.log("Database migration completed");
});
