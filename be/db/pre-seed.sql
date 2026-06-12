-- pre-seed.sql
-- Seeds staff_accounts FIRST so that seed.sql's inserts into
-- class_registrations, classrooms, and teaching_assignments
-- (which reference staff_accounts.id) don't fail with FK violations.
-- seed.sql uses ON CONFLICT DO UPDATE so these rows will simply be updated.

INSERT INTO staff_accounts (id, display_name, email, password_hash, role, created_at)
VALUES
    (1, 'Ada Lovelace',  'it-admin@brillaracademy.edu',    '$2a$10$nL8DH4FX53TBjccqOUFtkucOoZPdbdd/f4SXMxv8ENjS/pUadeUX2', 'IT_ADMIN',      '2024-08-01T09:00:00Z'),
    (2, 'Grace Hopper',  'faculty@brillaracademy.edu',     '$2a$10$nL8DH4FX53TBjccqOUFtkucOoZPdbdd/f4SXMxv8ENjS/pUadeUX2', 'TEACHER',       '2024-08-01T10:00:00Z'),
    (3, 'Mary Johnson',  'admin-office@brillaracademy.edu','$2a$10$nL8DH4FX53TBjccqOUFtkucOoZPdbdd/f4SXMxv8ENjS/pUadeUX2', 'STUDENT_ADMIN', '2024-08-01T11:15:00Z')
ON CONFLICT (id) DO UPDATE
SET display_name   = EXCLUDED.display_name,
    email          = EXCLUDED.email,
    password_hash  = EXCLUDED.password_hash,
    role           = EXCLUDED.role,
    created_at     = EXCLUDED.created_at;
