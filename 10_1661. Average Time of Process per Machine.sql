--Link: https://leetcode.com/problems/average-time-of-process-per-machine/
--O(n^2)
Select a1.machine_id, Round(AVG(a2.timestamp - a1.timestamp)::numeric,3) as processing_time
From Activity a1
Join Activity a2
On a1.machine_id = a2.machine_id And a1.process_id = a2.process_id
Where a1.activity_type = 'start' And a2.activity_type = 'end'
Group By a1.machine_id


--Or
--more optimized: O(n)
With machine_data As(
    Select machine_id,
        Sum(Case When activity_type = 'start' then -timestamp Else timestamp End) as total_duration,
        Count(Distinct process_id) as process_count
    From Activity
    Group By machine_id
)
Select machine_id, Round((total_duration/process_count)::numeric,3) as processing_time
From machine_data

