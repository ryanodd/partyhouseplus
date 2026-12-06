if (waitTimer > 0)
{
    waitTimer -= 1;
}
else
{
    alarm[11] = -1;
    blinkToggle = false;
}

if (instance_exists(player))
{
    x = player.x;
    y = player.y;
    faceLeft = player.faceLeft;
}
