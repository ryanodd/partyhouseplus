event_inherited();

if (!scrOnScreen())
{
    canShoot = false;
}
else if (scrOnScreen() && !canShoot)
{
    canShoot = true;
    alarm[0] = 200;
    alarm[1] = 310;
    alarm[2] = 450;
}
