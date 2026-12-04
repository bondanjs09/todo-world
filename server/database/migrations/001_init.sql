-- =============================================
-- Database : tw_db
-- Migration: 001_init.sql
-- Description:
--   Create user and todo tables
-- =============================================


PRAGMA foreign_keys = ON;

-- =============================================
-- Table: tw_migrations_tbl
-- =============================================


CREATE TABLE IF NOT EXISTS tw_migrations_tbl (

    id INTEGER PRIMARY KEY AUTOINCREMENT,

    migration_name VARCHAR(255) NOT NULL UNIQUE,

    executed_at TIMESTAMP NOT NULL
        DEFAULT CURRENT_TIMESTAMP

);

-- =============================================
-- Table: tw_users_tbl
-- =============================================

CREATE TABLE IF NOT EXISTS tw_users_tbl (

    id INTEGER PRIMARY KEY AUTOINCREMENT,

    first_name VARCHAR(50) NOT NULL,

    last_name VARCHAR(60),

    username VARCHAR(70) NOT NULL UNIQUE,

    role TEXT NOT NULL
        CHECK (
            role IN (
                'USER',
                'ADMIN',
                'SUPERADMIN'
            )
        )
        DEFAULT 'USER',


    is_active INTEGER NOT NULL DEFAULT 1,


    created_at TIMESTAMP NOT NULL
        DEFAULT CURRENT_TIMESTAMP,


    updated_at TIMESTAMP NOT NULL
        DEFAULT CURRENT_TIMESTAMP,


    deleted_at TIMESTAMP

);



-- =============================================
-- Table: tw_todos_work_tbl
-- =============================================

CREATE TABLE IF NOT EXISTS tw_todos_work_tbl (

    id INTEGER PRIMARY KEY AUTOINCREMENT,


    title VARCHAR(100) NOT NULL,


    notes VARCHAR(200),


    category TEXT NOT NULL
        CHECK (
            category IN (
                'WORK',
                'HOME'
            )
        )
        DEFAULT 'WORK',


    is_complete INTEGER NOT NULL DEFAULT 0,


    is_active INTEGER NOT NULL DEFAULT 1,


    created_at TIMESTAMP NOT NULL
        DEFAULT CURRENT_TIMESTAMP,


    updated_at TIMESTAMP
        DEFAULT CURRENT_TIMESTAMP,


    deleted_at TIMESTAMP,


    created_by INTEGER NOT NULL,


    updated_by INTEGER,


    deleted_by INTEGER,


    CONSTRAINT fk_todo_created_by
        FOREIGN KEY(created_by)
        REFERENCES tw_users_tbl(id),


    CONSTRAINT fk_todo_updated_by
        FOREIGN KEY(updated_by)
        REFERENCES tw_users_tbl(id),


    CONSTRAINT fk_todo_deleted_by
        FOREIGN KEY(deleted_by)
        REFERENCES tw_users_tbl(id)

);



-- =============================================
-- Index
-- =============================================


CREATE INDEX IF NOT EXISTS idx_users_username
ON tw_users_tbl(username);



CREATE INDEX IF NOT EXISTS idx_todos_created_by
ON tw_todos_work_tbl(created_by);



CREATE INDEX IF NOT EXISTS idx_todos_status
ON tw_todos_work_tbl(
    is_complete,
    is_active
);



CREATE INDEX IF NOT EXISTS idx_todos_category
ON tw_todos_work_tbl(category);
