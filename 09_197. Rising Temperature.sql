--Link: https://leetcode.com/problems/rising-temperature/

Select w1.id
From Weather As w1, Weather As w2
Where w1.recordDate = w2.recordDate + Interval '1 day'
    And w1.temperature > w2.temperature

--or
With temp_data As (
    Select id, recordDate, temperature,
            LAG(temperature) Over (Order By recordDate) as prev_temp,
            LAG(recordDate) Over(Order By recordDate) As prev_date
            From Weather
)

Select id
From temp_data
Where temperature > prev_temp
    And (recordDate - prev_date)=1
