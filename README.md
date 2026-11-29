# Invoice Aging SQL

A SQLite report that groups outstanding invoice balances by customer and days overdue. It uses a date-filtered left join, common table expressions, and integer cents. The demo data is synthetic.

## Run

```sh
cat demo.sql aging.sql | sqlite3 -header -column :memory:
```

Expected results for November 29, 2026:

| Customer | Bucket | Outstanding cents |
| --- | --- | ---: |
| North Depot | 1-30 days | 9000 |
| South Depot | current | 5000 |
| West Depot | current | 6000 |

The report includes payments through the cutoff date. It excludes settled invoices and keeps invoices due that day in the current bucket. Change the date in `aging.sql` to rerun the report. The demo assumes all invoices already existed at the cutoff and uses one currency. Customer credits are outside its scope.

**Resume bullet:** Built a SQLite invoice aging report that groups receivables by customer and overdue bucket and verifies cutoff behavior for split, future, and full payments.
