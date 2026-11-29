CREATE TABLE invoices (
    id INTEGER PRIMARY KEY,
    customer TEXT NOT NULL,
    due_on TEXT NOT NULL,
    amount_cents INTEGER NOT NULL CHECK (amount_cents > 0)
);

CREATE TABLE payments (
    id INTEGER PRIMARY KEY,
    invoice_id INTEGER NOT NULL REFERENCES invoices(id),
    paid_on TEXT NOT NULL,
    amount_cents INTEGER NOT NULL CHECK (amount_cents > 0)
);

CREATE INDEX payments_by_invoice_date ON payments(invoice_id, paid_on);

INSERT INTO invoices VALUES
    (1, 'North Depot', '2026-11-20', 12000),
    (2, 'South Depot', '2026-12-01', 5000),
    (3, 'North Depot', '2026-10-01', 20000),
    (4, 'West Depot', '2026-11-29', 6000);

INSERT INTO payments VALUES
    (1, 1, '2026-11-22', 2000),
    (2, 1, '2026-11-29', 1000),
    (3, 1, '2026-12-02', 9000),
    (4, 3, '2026-11-15', 20000);
