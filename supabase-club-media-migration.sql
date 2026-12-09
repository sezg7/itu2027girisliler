-- Adds the public image bucket used for profile avatars and shared photos.
-- This does not delete or modify existing accounts, profiles, or stored objects.
begin;

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values (
  'club-media',
  'club-media',
  true,
  5242880,
  array['image/jpeg', 'image/png', 'image/webp']
)
on conflict (id) do update set
  public = excluded.public,
  file_size_limit = excluded.file_size_limit,
  allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists "Herkes kulüp görsellerini görebilir" on storage.objects;
create policy "Herkes kulüp görsellerini görebilir"
on storage.objects for select
using (bucket_id = 'club-media');

drop policy if exists "Üyeler kendi kulüp görsellerini yükleyebilir" on storage.objects;
create policy "Üyeler kendi kulüp görsellerini yükleyebilir"
on storage.objects for insert to authenticated
with check (
  bucket_id = 'club-media'
  and (storage.foldername(name))[1] = (select auth.uid())::text
);

drop policy if exists "Üyeler kendi kulüp görsellerini güncelleyebilir" on storage.objects;
create policy "Üyeler kendi kulüp görsellerini güncelleyebilir"
on storage.objects for update to authenticated
using (
  bucket_id = 'club-media'
  and (storage.foldername(name))[1] = (select auth.uid())::text
)
with check (
  bucket_id = 'club-media'
  and (storage.foldername(name))[1] = (select auth.uid())::text
);

drop policy if exists "Üyeler kendi kulüp görsellerini silebilir" on storage.objects;
create policy "Üyeler kendi kulüp görsellerini silebilir"
on storage.objects for delete to authenticated
using (
  bucket_id = 'club-media'
  and (storage.foldername(name))[1] = (select auth.uid())::text
);

commit;
