-- Users
CREATE TABLE users (
  id UUID PRIMARY KEY,
  name VARCHAR(128) NOT NULL,
  phone VARCHAR(32),
  role VARCHAR(16) NOT NULL, -- 'owner', 'employee', 'manager'
  pin_hash VARCHAR(256),
  device_id VARCHAR(128),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);

-- Milk Intake
CREATE TABLE intakes (
  id UUID PRIMARY KEY,
  liters NUMERIC(8,2) NOT NULL,
  cost_per_liter NUMERIC(10,2),
  supplier VARCHAR(128),
  photo_url TEXT,
  created_by UUID REFERENCES users(id),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);

-- Shifts
CREATE TABLE shifts (
  id UUID PRIMARY KEY,
  user_id UUID REFERENCES users(id),
  start_time TIMESTAMP WITH TIME ZONE,
  end_time TIMESTAMP WITH TIME ZONE,
  opening_stock_liters NUMERIC(8,2),
  closing_stock_liters NUMERIC(8,2),
  opening_kundas INT,
  closing_kundas INT,
  cash_collected NUMERIC(12,2),
  notes TEXT
);

-- Sales Summaries (per shift)
CREATE TABLE sales_summaries (
  id UUID PRIMARY KEY,
  shift_id UUID REFERENCES shifts(id),
  milk_sold_liters NUMERIC(8,2),
  dahi_sold_kundas INT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);

-- Hotel Supplies
CREATE TABLE supplies (
  id UUID PRIMARY KEY,
  shift_id UUID REFERENCES shifts(id),
  hotel_name VARCHAR(128),
  liters NUMERIC(8,2),
  rate NUMERIC(10,2),
  payment_type VARCHAR(16), -- 'cash' or 'credit'
  proof_url TEXT,
  created_by UUID REFERENCES users(id),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);

-- Dahi Conversion
CREATE TABLE dahi_conversions (
  id UUID PRIMARY KEY,
  input_liters NUMERIC(8,2),
  output_kundas INT,
  created_by UUID REFERENCES users(id),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);

-- Expenses
CREATE TABLE expenses (
  id UUID PRIMARY KEY,
  category VARCHAR(64),
  amount NUMERIC(12,2),
  description TEXT,
  created_by UUID REFERENCES users(id),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);

-- Pending Payments
CREATE TABLE pending_payments (
  id UUID PRIMARY KEY,
  supply_id UUID REFERENCES supplies(id),
  amount_due NUMERIC(12,2),
  due_date DATE,
  paid BOOLEAN DEFAULT false,
  paid_at TIMESTAMP WITH TIME ZONE,
  marked_by UUID REFERENCES users(id)
);

-- Audit Log
CREATE TABLE audit_logs (
  id UUID PRIMARY KEY,
  entity VARCHAR(64),
  entity_id UUID,
  action VARCHAR(32), -- 'create','edit','delete'
  old_value JSONB,
  new_value JSONB,
  performed_by UUID REFERENCES users(id),
  performed_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  device_info JSONB
);

-- Alerts
CREATE TABLE alerts (
  id UUID PRIMARY KEY,
  alert_type VARCHAR(64),
  message TEXT,
  severity VARCHAR(16),
  related_shift UUID,
  related_user UUID,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  resolved BOOLEAN DEFAULT false,
  resolved_by UUID,
  resolved_at TIMESTAMP WITH TIME ZONE
);
