-- =============================================================================
-- Migration: Allow Super Admins to Manage Tenant Courts & Related Resources
-- Date: 2026-12-04
-- Description:
--   Platform super admins (admin_users.is_superadmin = true, e.g. superadmin@odc.com)
--   have a home company_id (e.g. 'client_001') that differs from the tenant
--   deployment they log into to assist or configure (e.g. 'chibs-n-dink').
--
--   While tenant_settings and cms-images RLS policies already allow
--   `au.is_superadmin = true`, the policies on `courts`, `blocked_time_slots`,
--   `qr_codes`, and `admin_audit_logs` only checked `au.company_id = <table>.company_id`,
--   causing UPDATE/INSERT/DELETE on courts to silently affect 0 rows for super admins.
-- =============================================================================

-- === COURTS ===
DROP POLICY IF EXISTS "courts_insert_admin" ON public.courts;
DROP POLICY IF EXISTS "courts_update_admin" ON public.courts;
DROP POLICY IF EXISTS "courts_delete_admin" ON public.courts;

CREATE POLICY "courts_insert_admin" ON public.courts
  FOR INSERT TO authenticated
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM public.admin_users au
      WHERE au.id = auth.uid()
        AND (au.is_superadmin = true OR au.company_id = courts.company_id)
    )
  );

CREATE POLICY "courts_update_admin" ON public.courts
  FOR UPDATE TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM public.admin_users au
      WHERE au.id = auth.uid()
        AND (au.is_superadmin = true OR au.company_id = courts.company_id)
    )
  )
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM public.admin_users au
      WHERE au.id = auth.uid()
        AND (au.is_superadmin = true OR au.company_id = courts.company_id)
    )
  );

CREATE POLICY "courts_delete_admin" ON public.courts
  FOR DELETE TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM public.admin_users au
      WHERE au.id = auth.uid()
        AND (au.is_superadmin = true OR au.company_id = courts.company_id)
    )
  );

-- === BLOCKED_TIME_SLOTS ===
DROP POLICY IF EXISTS "blocked_slots_insert_admin" ON public.blocked_time_slots;
DROP POLICY IF EXISTS "blocked_slots_update_admin" ON public.blocked_time_slots;
DROP POLICY IF EXISTS "blocked_slots_delete_admin" ON public.blocked_time_slots;

CREATE POLICY "blocked_slots_insert_admin" ON public.blocked_time_slots
  FOR INSERT TO authenticated
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM public.admin_users au
      WHERE au.id = auth.uid()
        AND (au.is_superadmin = true OR au.company_id = blocked_time_slots.company_id)
    )
  );

CREATE POLICY "blocked_slots_update_admin" ON public.blocked_time_slots
  FOR UPDATE TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM public.admin_users au
      WHERE au.id = auth.uid()
        AND (au.is_superadmin = true OR au.company_id = blocked_time_slots.company_id)
    )
  )
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM public.admin_users au
      WHERE au.id = auth.uid()
        AND (au.is_superadmin = true OR au.company_id = blocked_time_slots.company_id)
    )
  );

CREATE POLICY "blocked_slots_delete_admin" ON public.blocked_time_slots
  FOR DELETE TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM public.admin_users au
      WHERE au.id = auth.uid()
        AND (au.is_superadmin = true OR au.company_id = blocked_time_slots.company_id)
    )
  );

-- === QR_CODES ===
DROP POLICY IF EXISTS "qr_insert_admin" ON public.qr_codes;
DROP POLICY IF EXISTS "qr_update_admin" ON public.qr_codes;
DROP POLICY IF EXISTS "qr_delete_admin" ON public.qr_codes;

CREATE POLICY "qr_insert_admin" ON public.qr_codes
  FOR INSERT TO authenticated
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM public.admin_users au
      WHERE au.id = auth.uid()
        AND (au.is_superadmin = true OR au.company_id = qr_codes.company_id)
    )
  );

CREATE POLICY "qr_update_admin" ON public.qr_codes
  FOR UPDATE TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM public.admin_users au
      WHERE au.id = auth.uid()
        AND (au.is_superadmin = true OR au.company_id = qr_codes.company_id)
    )
  )
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM public.admin_users au
      WHERE au.id = auth.uid()
        AND (au.is_superadmin = true OR au.company_id = qr_codes.company_id)
    )
  );

CREATE POLICY "qr_delete_admin" ON public.qr_codes
  FOR DELETE TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM public.admin_users au
      WHERE au.id = auth.uid()
        AND (au.is_superadmin = true OR au.company_id = qr_codes.company_id)
    )
  );
