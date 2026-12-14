alter extension "pgcrypto" update to '1.4';

create sequence "public"."files_id_seq";

create table "public"."files" (
    "id" integer not null default nextval('files_id_seq'::regclass),
    "uuid" text,
    "filename" text not null,
    "key" text not null,
    "mimetype" text not null,
    "size" integer not null,
    "uploaded_at" timestamp with time zone default now()
);


alter table "public"."pages" add column "title" text;

alter sequence "public"."files_id_seq" owned by "public"."files"."id";

CREATE UNIQUE INDEX files_pkey ON public.files USING btree (id);

alter table "public"."files" add constraint "files_pkey" PRIMARY KEY using index "files_pkey";

alter table "public"."files" add constraint "files_uuid_fkey" FOREIGN KEY (uuid) REFERENCES users(uuid) not valid;

alter table "public"."files" validate constraint "files_uuid_fkey";


