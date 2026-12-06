if (triggerTimer)
{
    triggerTimer--;
    isFlickering = true;
}
else
{
    multi = false;
    isFlickering = false;
}

for (var i = 1; i <= 2; i++)
{
    if (playerTimer[i])
        playerTimer[i]--;
}
