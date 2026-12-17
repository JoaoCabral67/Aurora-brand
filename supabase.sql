-- Cole tudo isto no Supabase: SQL Editor > New query > Run

create table produtos (
  id bigint generated always as identity primary key,
  nome text not null,
  descricao text,
  preco numeric(10,2) not null,
  tamanhos text,              -- ex: "P,M,G"
  imagem_url text,
  ativo boolean not null default true,
  criado_em timestamptz not null default now()
);

alter table produtos enable row level security;

-- Visitantes: só veem produtos ativos
create policy "publico ve ativos" on produtos
  for select using (ativo = true);

-- Admin (usuário logado): vê, cria, edita e apaga
create policy "admin ve tudo"  on produtos for select to authenticated using (true);
create policy "admin insere"   on produtos for insert to authenticated with check (true);
create policy "admin edita"    on produtos for update to authenticated using (true);
create policy "admin apaga"    on produtos for delete to authenticated using (true);

-- Pasta de fotos (Storage)
insert into storage.buckets (id, name, public) values ('produtos', 'produtos', true);

create policy "fotos publicas" on storage.objects
  for select using (bucket_id = 'produtos');
create policy "admin envia fotos" on storage.objects
  for insert to authenticated with check (bucket_id = 'produtos');
create policy "admin apaga fotos" on storage.objects
  for delete to authenticated using (bucket_id = 'produtos');
