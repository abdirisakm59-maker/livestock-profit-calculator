-- PROPOSED STARTER SCHEMA ONLY.
-- Review and adapt before running. This schema is not connected to the current HTML prototype.
-- It assumes Supabase Auth is used and every transaction belongs to its owner.

create table if not exists public.trading_batches (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  batch_name text not null,
  animal_type text not null check (animal_type in ('camel','cattle','goats','sheep','poultry','other')),
  currency text not null check (currency in ('USD','SOS','KES','ETB')),
  quantity_purchased numeric(12,2) not null check (quantity_purchased > 0),
  purchase_total numeric(14,2) not null default 0 check (purchase_total >= 0),
  quantity_sold numeric(12,2) not null default 0 check (quantity_sold >= 0),
  sales_total numeric(14,2) not null default 0 check (sales_total >= 0),
  feed_cost numeric(14,2) not null default 0 check (feed_cost >= 0),
  veterinary_cost numeric(14,2) not null default 0 check (veterinary_cost >= 0),
  transport_cost numeric(14,2) not null default 0 check (transport_cost >= 0),
  labor_cost numeric(14,2) not null default 0 check (labor_cost >= 0),
  other_cost numeric(14,2) not null default 0 check (other_cost >= 0),
  notes text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint quantity_sold_not_above_purchased check (quantity_sold <= quantity_purchased)
);

alter table public.trading_batches enable row level security;

create policy "Users can read their own batches"
on public.trading_batches for select
using (auth.uid() = user_id);

create policy "Users can insert their own batches"
on public.trading_batches for insert
with check (auth.uid() = user_id);

create policy "Users can update their own batches"
on public.trading_batches for update
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

create policy "Users can delete their own batches"
on public.trading_batches for delete
using (auth.uid() = user_id);
