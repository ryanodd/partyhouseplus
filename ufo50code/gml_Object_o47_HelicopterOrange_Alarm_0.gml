if (shotcount >= 3)
{
    state = 3;
}
else
{
    if (verify(oPlayer))
        scr47EnemyBullet(x, y, point_direction(x, y, oPlayer.x, oPlayer.y), 2, 3, 8, -1);
    
    alarm[0] = 120;
}

shotcount += 1;
