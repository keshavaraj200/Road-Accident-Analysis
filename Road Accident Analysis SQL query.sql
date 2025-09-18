select * from road_accident

                                            ---Primary KPI's


--Total casualties
select sum(number_of_casualties) as total_casualties
from road_accident

--Total accidents in 2022
select sum(number_of_casualties) as CY_accidents
from road_accident
where year(accident_date) = '2022'

--Total accidents in 2022 in  dry road surface condition
select sum(number_of_casualties) as CY_accidents
from road_accident
where year(accident_date) = '2022' and road_surface_conditions = 'Dry'

--Total  accident in current year
select count(distinct accident_index) as CY_accidents
from road_accident
where year(accident_date) = '2022' 

--Total of fatal casualties
select sum(number_of_casualties) as CY_fatal_casualties
from road_accident
where accident_severity = 'Fatal'


--Total   fatal casualties in Crrent year
select sum(number_of_casualties) as CY_fatal_casualties
from road_accident
where year(accident_date) = '2022' and accident_severity = 'Fatal'

--Total  of Serious casualties
select sum(number_of_casualties) as CY_Serious_casualties
from road_accident
where accident_severity = 'Serious'

--Total   Serious casualties in Crrent year
select sum(number_of_casualties) as CY_Serious_casualties
from road_accident
where year(accident_date) = '2022' and accident_severity = 'Serious'

--Total of Slight casualties
select sum(number_of_casualties) as CY_Slight_casualties
from road_accident
where accident_severity = 'Slight'

--Total Slight casualties in Current year
select sum(number_of_casualties) as CY_Slight_casualties
from road_accident
where year(accident_date) = '2022' and accident_severity = 'Slight'

--% of Fatal Casualties
select cast(sum(number_of_casualties) as decimal(10,2)) * 100 /
(select cast(sum(number_of_casualties) as decimal(10,2)) from road_accident) as PCT
from road_accident
where  accident_severity = 'Fatal'

--% of Serious Casualties
select cast(sum(number_of_casualties) as decimal(10,2)) * 100 /
(select cast(sum(number_of_casualties) as decimal(10,2)) from road_accident) as PCT
from road_accident
where  accident_severity = 'Serious'


--% of Slight Casualties
select cast(sum(number_of_casualties) as decimal(10,2)) * 100 /
(select cast(sum(number_of_casualties) as decimal(10,2)) from road_accident) as PCT
from road_accident
where  accident_severity = 'Slight'


                                   --Secondary KPI's

--group the vehicle and find total casualties in each vehicle

select
    case
        when vehicle_type in ('Agricultural vehicle') then 'Agricultural'
        when vehicle_type in ('Car','Taxi/Private hire car') then 'Cars'
        when vehicle_type in ('Motorcycle 125cc and under','Motorcycle 50cc and under',
                              'Motorcycle 125cc and up to 500cc','Motorcycle over 500cc','Pedal cycle') then 'Bike'
        when vehicle_type in ('Bus or Coach ( 17 or more pass seats)','Minibus (8 - 16 passenger seats)') then 'Bus'
        when vehicle_type in ('Goods 7.5 tonnes mgw and over','Goods over 3.5t. and under 7.5t','Van / Goods 3.5 tonnes mgw or under') then 'Van'
        else 'others'

    end as vehicle_group,
    sum(number_of_casualties) as CY_Casualaties
    from road_accident
    --where year(accident_date) = '2022'
    group by
        case
        when vehicle_type in ('Agricultural vehicle') then 'Agricultural'
        when vehicle_type in ('Car','Taxi/Private hire car') then 'Cars'
        when vehicle_type in ('Motorcycle 125cc and under','Motorcycle 50cc and under',
                              'Motorcycle 125cc and up to 500cc','Motorcycle over 500cc','Pedal cycle') then 'Bike'
        when vehicle_type in ('Bus or Coach ( 17 or more pass seats)','Minibus (8 - 16 passenger seats)') then 'Bus'
        when vehicle_type in ('Goods 7.5 tonnes mgw and over','Goods over 3.5t. and under 7.5t','Van / Goods 3.5 tonnes mgw or under') then 'Van'
        else 'others'

    end


 --Total  casualties of each month in curret year 

    select datename(month ,accident_date) as month_name
    ,sum(number_of_casualties)  as CY_casualties
    from road_accident
    where year (accident_date) = '2022'
    group by month(accident_date),datename(month ,accident_date)
    order by month(accident_date) ;
    
    --Total  casualties of each month in Previews year 

    select datename(month ,accident_date) as month_name
    ,sum(number_of_casualties)  as PVY_casualties
    from road_accident
    where year (accident_date) = '2021'
    group by month(accident_date),datename(month ,accident_date)
    order by month(accident_date) ;


         --Total  casualties of road type accident in current year 
     select road_type, sum(number_of_casualties)  as CY_casualties
     from road_accident
     where year (accident_date)= '2022'
     group by  road_type


     --Total  casualties of road type accident in Previews year 
     select road_type, sum(number_of_casualties)  as PVY_casualties
     from road_accident
     where year (accident_date)= '2021'
     group by  road_type


          --Total  % of casualties of Urban or rural area  
     select urban_or_rural_area ,sum(number_of_casualties)as Total_casualties,cast( sum(number_of_casualties) as decimal (10,2)) *100 / (select cast( sum(number_of_casualties) as decimal (10,2))  
     from road_accident)   as PCT
     from road_accident
     group by  urban_or_rural_area


 -- casualties by light condition  
select
    case
        when light_conditions in ('Daylight') then 'Day'
        when light_conditions  in ('Darkness - lighting uknown','Darkness - lights lit','Darkness - lights unlit','Darkness - no lights ') then 'Night'
      
    end as light_conditions ,
   CAST(cast(sum(number_of_casualties)as decimal(10,2)) *100 /
   (select cast(sum(number_of_casualties)as decimal(10,2)) from road_accident 
   where year(accident_date) ='2022') as decimal(10,2))
   as CY_casualties_PCT

from road_accident
 where year(accident_date) ='2022'
 group by 
   case
        when light_conditions in ('Daylight') then 'Day'
        when light_conditions  in ('Darkness - lighting uknown','Darkness - lights lit','Darkness - lights unlit','Darkness - no lights ') then 'Night'
      
    end

--top 10 location by the total casualties
select Top 10 local_authority,sum(number_of_casualties) as Total_Casualties
from road_accident 
group by local_authority
order by local_authority desc
