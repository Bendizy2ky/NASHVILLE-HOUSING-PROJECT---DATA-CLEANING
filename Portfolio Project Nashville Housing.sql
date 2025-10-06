select *
from [PORTFOLIO PROJECT]..Nashville_Housing
  
 --Standardize data format

 select converted_sale_date
from [PORTFOLIO PROJECT]..Nashville_Housing


 select SaleDate, convert(date,SaleDate) as Converted_Sale_Date
from [PORTFOLIO PROJECT]..Nashville_Housing
  
  --this update did not work so i will be using alter below for the SALEDATE column
  --update [PORTFOLIO PROJECT]..Nashville_Housing
  --set SaleDate = convert(date,SaleDate)


  alter table [PORTFOLIO PROJECT]..Nashville_Housing
  add Converted_sale_date date

  update [PORTFOLIO PROJECT]..Nashville_Housing
  set converted_sale_date = convert(date,saledate)

   select converted_sale_date
from [PORTFOLIO PROJECT]..Nashville_Housing


  --Populate Property Address Data

     select *
from [PORTFOLIO PROJECT]..Nashville_Housing
--where PropertyAddress is null

   select PropertyAddress
from [PORTFOLIO PROJECT]..Nashville_Housing
where PropertyAddress is null


select a.ParcelID, a.PropertyAddress,b.ParcelID,b.PropertyAddress, ISNULL(a.parcelID,b.ParcelID)
from [PORTFOLIO PROJECT]..Nashville_Housing a
join [PORTFOLIO PROJECT]..Nashville_Housing b
on a.ParcelID = b.ParcelID
and a.[UniqueID ] <> b.[UniqueID ]
where a.PropertyAddress is null


update a
set propertyaddress = ISNULL(a.parcelID,b.ParcelID)
from [PORTFOLIO PROJECT]..Nashville_Housing a
join [PORTFOLIO PROJECT]..Nashville_Housing b
on a.ParcelID = b.ParcelID
and a.[UniqueID ] <> b.[UniqueID ]
where a.PropertyAddress is null



--BREAKING OUT ADDRESS INTO INDIVIDUAL COLUMNS (address, city and state)

select *
from [PORTFOLIO PROJECT]..Nashville_Housing




--select 
--substring (PropertyAddress, 1, CHARINDEX(',',PropertyAddress) -1 ) as Address,
--substring (propertyaddress, CHARINDEX(',',PropertyAddress) +1, len(PropertyAddress)) as address
--from [PORTFOLIO PROJECT]..Nashville_Housing


-- alter table [PORTFOLIO PROJECT]..Nashville_Housing
--  add PropertyAddress_Split nvarchar(255);

--  update [PORTFOLIO PROJECT]..Nashville_Housing
--  set PropertyAddress_Split = substring (PropertyAddress, 1, CHARINDEX(',',PropertyAddress) -1)

--   alter table [PORTFOLIO PROJECT]..Nashville_Housing
--  add PropertyCity_Split nvarchar(255)

--  update [PORTFOLIO PROJECT]..Nashville_Housing
--  set PropertyCity_Split = substring (propertyaddress,CHARINDEX(',',PropertyAddress) +1, len(PropertyAddress))

--ANOTHER WAY OF DOING BREAKING INTO INDIVIDUAL COLUMNS IS THIS:-

select PropertyAddress
from [PORTFOLIO PROJECT]..Nashville_Housing


select 
PARSENAME(replace(PropertyAddress,',','.'), 2),
PARSENAME(replace(PropertyAddress,',','.'), 1)
from [PORTFOLIO PROJECT]..Nashville_Housing



 alter table [PORTFOLIO PROJECT]..Nashville_Housing
  add PropertyAddress_Split_Correct nvarchar(255);

  update [PORTFOLIO PROJECT]..Nashville_Housing
  set PropertyAddress_Split_Correct = PARSENAME(replace(PropertyAddress,',','.'), 2)

   alter table [PORTFOLIO PROJECT]..Nashville_Housing
  add PropertyCity_Split_correct nvarchar(255)

  update [PORTFOLIO PROJECT]..Nashville_Housing
  set PropertyCity_Split_correct = PARSENAME(replace(PropertyAddress,',','.'), 1)


  select OwnerAddress
from [PORTFOLIO PROJECT]..Nashville_Housing

select 
PARSENAME(replace(owneraddress,',','.'),3),
PARSENAME(replace(owneraddress,',','.'),2),
PARSENAME(replace(owneraddress,',','.'),1)
from [PORTFOLIO PROJECT]..Nashville_Housing


alter table [PORTFOLIO PROJECT]..Nashville_Housing
add OwnerAddress_Split nvarchar(255)


update [PORTFOLIO PROJECT]..Nashville_Housing
set OwnerAddress_split = PARSENAME(replace(owneraddress,',','.'),3)


alter table [PORTFOLIO PROJECT]..Nashville_Housing
add OwnerCity_split nvarchar(255)


update [PORTFOLIO PROJECT]..Nashville_Housing
set OwnerCity_split = PARSENAME(replace(owneraddress,',','.'),2)

alter table [PORTFOLIO PROJECT]..Nashville_Housing
add OwnerState_split nvarchar(255)


update [PORTFOLIO PROJECT]..Nashville_Housing
set OwnerState_split = PARSENAME(replace(owneraddress,',','.'),1)


--CHANGE Y AND N TO YES AND NO IN SOLDASVACANT COLUMN

select distinct(SoldAsVacant), count(SoldAsVacant)
from [PORTFOLIO PROJECT]..Nashville_Housing
group by SoldAsVacant
order by 2

select SoldAsVacant,
case when SoldAsVacant = 'Y' then 'Yes'
     when SoldAsVacant = 'N' then 'No'
     else SoldAsVacant
     end
from [PORTFOLIO PROJECT]..Nashville_Housing


update [PORTFOLIO PROJECT]..Nashville_Housing
set SoldAsVacant = case when SoldAsVacant = 'Y' then 'Yes'
                   when SoldAsVacant = 'N' then 'No'
                   else SoldAsVacant
                   end


select SoldAsVacant
from [PORTFOLIO PROJECT]..Nashville_Housing



--REMOVE DUPLICATES



with row_num_cte as(
select *,
    ROW_NUMBER() over (
    partition by parcelID,
                 propertyaddress,
                 Saleprice,
                 saledate,
                 legalreference
                 order by
                    uniqueid
                ) row_num
from [PORTFOLIO PROJECT]..Nashville_Housing
--order by ParcelID

)
select *
from row_num_cte 
where row_num >1
--order by  landuse


--DELETE COLUMNS

alter table [PORTFOLIO PROJECT]..Nashville_Housing
drop column saledate, propertyaddress_split, propertycity_split

delete from [PORTFOLIO PROJECT]..Nashville_Housing
WHERE OwnerName IS NULL AND OwnerAddress IS NULL

ALTER TABLE  [PORTFOLIO PROJECT]..Nashville_Housing
DROP COLUMN Total_No_Of_LandUse

--DATA CLEANING ENDS HERE





