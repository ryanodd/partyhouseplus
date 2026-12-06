if (!active || ydrop < -152)
    exit;

draw_sprite(s38_eeQueenUfo, floor(ufoImg), x, y + 64);
event_inherited();

if (stateShot == 1)
{
    if ((tShot % 3) == 0)
        draw_sprite(s38_Bullet10, 0, x + xGun[posShot], y + yGun);
}
