alter extension "pgcrypto" update to '1.4';

create sequence "public"."pages_id_seq";

create sequence "public"."stickies_id_seq";

alter table "public"."feed" drop constraint "feed_uui_fkey";

alter table "public"."journals" drop constraint "journals_id_key";

alter table "public"."journals" drop constraint "journals_uuid_fkey";

alter table "public"."feed" drop constraint "id_pkey";

drop index if exists "public"."journals_id_key";

drop index if exists "public"."id_pkey";

drop table "public"."feed";

drop table "public"."journals";

create table "public"."pages" (
    "id" integer not null default nextval('pages_id_seq'::regclass),
    "username" character varying(150),
    "content" text,
    "is_private" boolean,
    "created_at" timestamp without time zone,
    "updated_at" timestamp without time zone,
    "week_day" character varying(20),
    "is_draft" boolean,
    "uuid" text not null
);


create table "public"."stickies" (
    "uuid" text not null,
    "username" character varying(100),
    "note" text,
    "delete_at" timestamp with time zone,
    "saved_at" timestamp with time zone,
    "id" integer not null default nextval('stickies_id_seq'::regclass)
);


alter sequence "public"."pages_id_seq" owned by "public"."pages"."id";

alter sequence "public"."stickies_id_seq" owned by "public"."stickies"."id";

drop sequence if exists "public"."feed_id_seq";

drop sequence if exists "public"."journals_id_seq";

CREATE UNIQUE INDEX pages_id_key ON public.pages USING btree (id);

CREATE UNIQUE INDEX id_pkey ON public.stickies USING btree (id);

alter table "public"."stickies" add constraint "id_pkey" PRIMARY KEY using index "id_pkey";

alter table "public"."pages" add constraint "pages_id_key" UNIQUE using index "pages_id_key";

alter table "public"."pages" add constraint "pages_uuid_fkey" FOREIGN KEY (uuid) REFERENCES users(uuid) not valid;

alter table "public"."pages" validate constraint "pages_uuid_fkey";

alter table "public"."stickies" add constraint "stickies_uuid_fkey" FOREIGN KEY (uuid) REFERENCES users(uuid) not valid;

alter table "public"."stickies" validate constraint "stickies_uuid_fkey";


