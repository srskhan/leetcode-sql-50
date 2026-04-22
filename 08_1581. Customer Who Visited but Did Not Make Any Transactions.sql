--link: https://leetcode.com/problems/customer-who-visited-but-did-not-make-any-transactions/

Select customer_id, count(*) as count_no_trans
From Visits
Where visit_id Not In (Select Distinct visit_id From Transactions)
Group By customer_id

--Or
Select v.customer_id, count(v.visit_id) as count_no_trans
From Visits as v
Left join Transactions as t
On v.visit_id = t.visit_id
Where t.transaction_id is Null
Group By customer_id