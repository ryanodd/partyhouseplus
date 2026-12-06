blinkToggle = !blinkToggle;

if (!blinkToggle)
{
    with (o09__Game)
        scrSfx(soundGoHand, 50, false, false);
}

alarm[1] = blinkTime;
