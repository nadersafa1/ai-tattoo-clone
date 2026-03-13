-- Enforce 1 free generation per user

-- 1. Update the column default to 1
ALTER TABLE "usage" ALTER COLUMN "limit" SET DEFAULT 1;

-- 2. Update existing free-tier users who still have limit > 1
UPDATE public."usage"
SET "limit" = 1
WHERE "entitlement" = 'free' AND "limit" > 1;

-- 3. Update the trigger function to use limit = 1 for new users
CREATE OR REPLACE FUNCTION public.fn_init_usage_on_user_insert()
RETURNS trigger
LANGUAGE plpgsql
AS $$
DECLARE
  v_period_start timestamp;
  v_period_end   timestamp;
BEGIN
  v_period_start := now();
  v_period_end   := '2099-12-31 23:59:59.999'::timestamp;

  INSERT INTO public."usage" (
    "userId","entitlement","periodStart","periodEnd","count","limit","revenuecatUserId"
  )
  VALUES (NEW.id, 'free', v_period_start, v_period_end, 0, 1, NEW.id)
  ON CONFLICT ("userId","entitlement","periodStart") DO NOTHING;

  RETURN NEW;
END;
$$;
