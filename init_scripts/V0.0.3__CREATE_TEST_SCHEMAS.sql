-- Create the database for testing
CREATE DATABASE survey_test;
\c survey_test

-- As on the survey database (V0.0.1): the schema owner creates reporting schemas here too.
GRANT CONNECT, CREATE ON DATABASE survey_test TO dbowner;
GRANT CONNECT ON DATABASE survey_test TO dbuser;

CREATE SCHEMA survey AUTHORIZATION survey_db_owner;
GRANT USAGE on SCHEMA survey to survey_db_user;

CREATE SCHEMA surveyreport AUTHORIZATION survey_db_owner;
GRANT USAGE on SCHEMA surveyreport to survey_db_report;
GRANT USAGE on SCHEMA surveyreport to survey_db_admin;
GRANT USAGE on SCHEMA surveyreport to survey_db_user;

GRANT USAGE, CREATE ON SCHEMA surveyreport TO dbowner;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA surveyreport TO dbowner;
ALTER DEFAULT PRIVILEGES IN SCHEMA surveyreport GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO dbowner;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA surveyreport TO dbowner;
ALTER DEFAULT PRIVILEGES IN SCHEMA surveyreport GRANT USAGE ON SEQUENCES TO dbowner;
