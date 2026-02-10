-- Create the quote_requests table
-- Run this SQL in your Supabase SQL Editor (Database → SQL Editor)

create table quote_requests (
  id uuid default gen_random_uuid() primary key,
  name text not null,
  email text not null,
  description text not null,
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

-- Enable Row Level Security
alter table quote_requests enable row level security;

-- Create policy to allow anyone to insert (submit forms)
-- This allows the public to submit quote requests
CREATE POLICY "Allow anonymous inserts" 
ON quote_requests 
FOR INSERT 
TO anon 
WITH CHECK (true);

-- Create policy to allow authenticated users to read (for admin access)
-- This allows you to view submissions when logged into Supabase
create policy "Allow authenticated reads"
  on quote_requests
  for select
  to authenticated
  using (true);

-- Optional: Create an index on created_at for faster sorting
create index quote_requests_created_at_idx on quote_requests(created_at desc);
