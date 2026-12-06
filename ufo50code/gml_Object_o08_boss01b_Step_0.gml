if (state == 1)
{
    if ((++t % 30) == 0)
    {
        image_index = iimg;
        image_speed = 0;
        
        if (verify(oPlayer))
            scr08_enemyShoot(0, x, y, z, oPlayer.x, oPlayer.y);
        
        state = 0;
    }
}

if (iimg == 0)
{
    if (image_index >= 2)
        image_index = 0;
}
else if (image_index >= 4)
{
    image_index = 2;
}

scr08_perspective();
