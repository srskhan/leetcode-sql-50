--Link: https://leetcode.com/problems/article-views-i/
Select Distinct author_id as id
From Views
Where author_id = viewer_id
Order By id asc