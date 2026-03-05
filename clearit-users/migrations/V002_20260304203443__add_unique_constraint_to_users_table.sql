CREATE UNIQUE INDEX unique_full_name_ci_trim
ON clearit_users (
    LOWER(TRIM(first_name)),
    LOWER(TRIM(last_name))
);
COMMENT ON INDEX unique_full_name_ci_trim IS 'Ensures no duplicate first_name + last_name (case-insensitive, trimmed)';