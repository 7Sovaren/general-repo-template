#Fetch hash of last commited tag.
$TAG_COMMIT=$(git rev-list --tags --max-count=1)
$COMMIT_COUNT=0

#if the tag exists, fetch the amount of commits since last tag.
if(![string]::IsNullOrEmpty($TAG_COMMIT)){
  $TAG=$(git describe --tags "$TAG_COMMIT")
  $COMMIT_COUNT=$(git rev-list "$TAG..HEAD" --count)
}
else{
  $COMMIT_COUNT=$(git rev-list HEAD --count)
}

$offset = (2-(Get-Date).DayOfWeek.value__);
$lastTuesday = (Get-Date).AddDays($offset);
Get-Date -Date $lastTuesday -UFormat "%y.%V.$COMMIT_COUNT"
