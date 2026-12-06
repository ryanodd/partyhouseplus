event_inherited();

if (!scrOnScreen())
{
    canShoot = false;
}
else if (scrOnScreen() && !canShoot)
{
    canShoot = true;
    alarm[0] = 20;
}
