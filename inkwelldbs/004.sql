alter extension "pgcrypto" update to '1.4';

alter table "public"."users" add column "acc_created_at" timestamp with time zone;


