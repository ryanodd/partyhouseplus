event_inherited();

if (!scrOnScreen())
{
    canShoot = false;
}
else if (scrOnScreen() && !canShoot)
{
    canShoot = true;
    alarm[0] = 30;
    alarm[1] = 60;
    alarm[2] = 200;
}
