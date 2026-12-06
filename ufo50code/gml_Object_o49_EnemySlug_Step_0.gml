event_inherited();

if (!hadFirstChild)
{
    event_user(0);
    hadFirstChild = true;
}

if (rageCounter >= RAGE_WARNING && rageCounter < RAGE_ONSET)
{
    speedRating -= 2;
}
else if (rageCounter >= RAGE_ONSET && !moveTimer)
{
    event_user(0);
    rageCounter = 0;
}
