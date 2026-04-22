-- Link: https://leetcode.com/problems/not-boring-movies/

Select * From Cinema
Where id%2!=0 And description != 'boring'
Order By rating Desc 

