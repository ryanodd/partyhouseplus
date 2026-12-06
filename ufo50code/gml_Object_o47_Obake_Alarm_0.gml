if (shotcount >= 6)
{
    state = 3;
}
else if (verify(oPlayer))
{
    var buldir = point_direction(x, y, oPlayer.x, oPlayer.y);
    buldir = clamp(buldir + scrIRandomRange(-10, 10), 225, 315);
    scr47EnemyBullet(x, y, buldir, 1, 1, 8, -1);
    alarm[0] = 90;
}

shotcount++;
