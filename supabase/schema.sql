CREATE TABLE IF NOT EXISTS prodify_tasks (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  title TEXT NOT NULL,
  description TEXT,
  category TEXT DEFAULT 'General',
  priority TEXT DEFAULT 'Medium',
  due_date TIMESTAMP WITH TIME ZONE,
  completed BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

ALTER TABLE prodify_tasks ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "public_rw_prodify_tasks" ON prodify_tasks;
CREATE POLICY "public_rw_prodify_tasks" ON prodify_tasks 
FOR ALL TO anon, authenticated 
USING (true) WITH CHECK (true);
