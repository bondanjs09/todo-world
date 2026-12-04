import fs from "node:fs";
import path from "node:path";

import db from "./sqlite";

export function runMigrations() {
  const migrationPath = path.resolve("server/database/migrations");

  const files = fs
    .readdirSync(migrationPath)
    .filter((file) => file.endsWith(".sql"))
    .sort();

  db.exec(`
        CREATE TABLE IF NOT EXISTS tw_migrations_tbl
        (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            migration_name TEXT NOT NULL UNIQUE,
            executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        )
    `);

  for (const file of files) {
    const exists = db
      .prepare(
        `
                SELECT id
                FROM tw_migrations_tbl
                WHERE migration_name = ?
            `,
      )
      .get(file);

    if (exists) {
      console.log(`Skip migration ${file}`);

      continue;
    }

    console.log(`Running migration ${file}`);

    const sql = fs.readFileSync(path.join(migrationPath, file), "utf-8");

    const transaction = db.transaction(() => {
      db.exec(sql);

      db.prepare(
        `
                    INSERT INTO tw_migrations_tbl
                    (
                        migration_name
                    )
                    VALUES(?)
                `,
      ).run(file);
    });

    transaction();
  }
}
