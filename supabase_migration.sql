-- ============================================
-- Personal Expense Tracker - Supabase Migration
-- ============================================
-- This file contains the complete database schema,
-- Row Level Security (RLS) policies, and setup
-- for the Personal Expense Tracker application.
-- ============================================

-- ============================================
-- 1. CREATE EXPENSES TABLE
-- ============================================
-- This table stores all user expenses with:
-- - id: Unique identifier (UUID)
-- - user_id: Foreign key to auth.users
-- - amount: Expense amount (decimal with 2 decimal places)
-- - category: Expense category (Food, Transport, etc.)
-- - note: Optional description
-- - expense_date: Date when expense occurred
-- - created_at: Timestamp of record creation

CREATE TABLE IF NOT EXISTS public.expenses (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  amount numeric(10,2) NOT NULL CHECK (amount > 0),
  category text NOT NULL,
  note text,
  expense_date date NOT NULL,
  created_at timestamptz NOT NULL DEFAULT now()
);

-- ============================================
-- 2. CREATE INDEXES FOR PERFORMANCE
-- ============================================
-- Index on user_id for faster queries
CREATE INDEX IF NOT EXISTS idx_expenses_user_id ON public.expenses(user_id);

-- Index on expense_date for date range queries
CREATE INDEX IF NOT EXISTS idx_expenses_date ON public.expenses(expense_date);

-- Index on category for category filtering
CREATE INDEX IF NOT EXISTS idx_expenses_category ON public.expenses(category);

-- Composite index for user_id and expense_date (common query pattern)
CREATE INDEX IF NOT EXISTS idx_expenses_user_date ON public.expenses(user_id, expense_date);

-- ============================================
-- 3. ENABLE ROW LEVEL SECURITY (RLS)
-- ============================================
-- RLS ensures users can only access their own data
ALTER TABLE public.expenses ENABLE ROW LEVEL SECURITY;

-- ============================================
-- 4. RLS POLICIES
-- ============================================

-- Policy: Users can SELECT only their own expenses
CREATE POLICY "Select own expenses"
ON public.expenses
FOR SELECT
USING (user_id = auth.uid());

-- Policy: Users can INSERT only their own expenses
-- WITH CHECK ensures user_id matches authenticated user
CREATE POLICY "Insert own expenses"
ON public.expenses
FOR INSERT
WITH CHECK (user_id = auth.uid());

-- Policy: Users can UPDATE only their own expenses
-- USING checks existing row, WITH CHECK validates new values
CREATE POLICY "Update own expenses"
ON public.expenses
FOR UPDATE
USING (user_id = auth.uid())
WITH CHECK (user_id = auth.uid());

-- Policy: Users can DELETE only their own expenses
CREATE POLICY "Delete own expenses"
ON public.expenses
FOR DELETE
USING (user_id = auth.uid());

-- ============================================
-- 5. ENABLE REALTIME
-- ============================================
-- Enable Realtime subscriptions for the expenses table
-- This allows the Flutter app to receive live updates
ALTER PUBLICATION supabase_realtime ADD TABLE public.expenses;

-- ============================================
-- MIGRATION COMPLETE
-- ============================================
-- After running this migration:
-- 1. Verify RLS is enabled: Check table settings in Supabase Dashboard
-- 2. Verify Realtime is enabled: Check Realtime section in Supabase Dashboard
-- 3. Test policies by creating expenses as different users
-- ============================================

