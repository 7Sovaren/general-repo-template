# DayOfWeek gives monday-sunday as enums, then i fetch the numerical value of the enum which is 1-7 where 1 is monday and 7 is sunday.


$offset = (2-(Get-Date).DayOfWeek.value__)+7;
$nextTuesday = (Get-Date).AddDays($offset);
Get-Date -Date $nextTuesday -UFormat "%y.%V.0"