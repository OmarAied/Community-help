
DO $$ BEGIN
    CREATE TYPE user_role AS ENUM ('coordinator', 'volunteer', 'community_member');
EXCEPTION
    WHEN duplicate_object THEN null;
END $$;


CREATE TABLE IF NOT EXISTS public.profiles (
  id UUID REFERENCES auth.users ON DELETE CASCADE PRIMARY KEY,
  full_name TEXT,
  role user_role DEFAULT 'community_member',
  phone_number TEXT,
  updated_at TIMESTAMPTZ DEFAULT now()
);


CREATE TABLE IF NOT EXISTS public.requests (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  created_at TIMESTAMPTZ DEFAULT now(),
  requester_name TEXT NOT NULL,
  requester_contact TEXT NOT NULL, 
  category TEXT NOT NULL,          
  description TEXT,
  status TEXT DEFAULT 'new',       
  assigned_to UUID REFERENCES public.profiles(id) ON DELETE SET NULL
);


ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.requests ENABLE ROW LEVEL SECURITY;