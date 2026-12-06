if (alarm[0] % 2 || alarm[0] > 30)
{
    visible = true;
    x += (image_xscale * 2);
    xprevious = x;
}
else
{
    visible = false;
}

event_user(EVENT_COLLISIONS);
attackIndex += 1;
