-- CourtFlow multi-sport event metadata; run once in the CourtFlow Supabase SQL Editor.
-- Existing sessions retain pickleball and Court 1, Court 2... via defaults/fallback.
ALTER TABLE public.cf_sessions
 ADD COLUMN IF NOT EXISTS sport text NOT NULL DEFAULT 'pickleball',
 ADD COLUMN IF NOT EXISTS court_labels text[] DEFAULT NULL;
DO $$ BEGIN
 IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname='cf_sessions_sport_check' AND conrelid='public.cf_sessions'::regclass) THEN
  ALTER TABLE public.cf_sessions ADD CONSTRAINT cf_sessions_sport_check CHECK (sport IN ('pickleball','badminton'));
 END IF;
 IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname='cf_sessions_court_labels_check' AND conrelid='public.cf_sessions'::regclass) THEN
  ALTER TABLE public.cf_sessions ADD CONSTRAINT cf_sessions_court_labels_check CHECK (
    court_labels IS NULL OR (
      cardinality(court_labels)=courts
      AND array_position(court_labels,NULL) IS NULL
    )
  );
 END IF;
END $$;
