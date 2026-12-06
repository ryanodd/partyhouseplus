if (tiredCount > 0)
{
    blinkToggle = !blinkToggle;
    blinkColor = global.palette[9];
}
else if (o35_Game.isShielded > 0)
{
    blinkToggle = !blinkToggle;
    blinkColor = global.palette[2];
}
else
{
    blinkToggle = true;
}

alarm[11] = 4;
