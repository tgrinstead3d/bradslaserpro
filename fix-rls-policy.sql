-- FINAL FIX: Grant INSERT to anon role explicitly
-- The issue is that the policy is for 'public' but Supabase uses 'anon' role
-- Run this in your Supabase SQL Editor

-- Drop the existing policy
DROP POLICY IF EXISTS "allow_all_inserts" ON public.quote_requests;

-- Create a new policy explicitly for the anon role
CREATE POLICY "allow_anon_inserts"
ON public.quote_requests
FOR INSERT
TO anon
WITH CHECK (true);

-- Verify the policy
SELECT policyname, roles, cmd, with_check
FROM pg_policies 
WHERE tablename = 'quote_requests';

-- You should see:
-- allow_anon_inserts | {anon} | INSERT | true
