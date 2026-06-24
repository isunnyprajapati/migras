alter extension "pgcrypto" update to '1.4';

alter table "public"."users" add column "token_expire_at" timestamp with time zone;


