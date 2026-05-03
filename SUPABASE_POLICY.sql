-- Ejecuta esto en Supabase SQL Editor si al pagar dice que no puede guardar el pedido.
-- Permite insertar pedidos desde tu web usando la anon public key.

alter table orders enable row level security;

create policy "Allow public order inserts"
on orders
for insert
to anon
with check (true);

create policy "Allow public order reads"
on orders
for select
to anon
using (true);
