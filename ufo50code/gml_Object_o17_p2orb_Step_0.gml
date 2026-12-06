if (invincibility > 0)
    invincibility -= 1;

if (blink > 0)
    blink -= 1;

if (instance_exists(oPlayer))
{
    x = oPlayer.x + (cos(angle) * dist);
    y = oPlayer.y + (sin(angle) * dist);
    angle += 0.017453292519943295;
}
else
{
    instance_destroy();
}
