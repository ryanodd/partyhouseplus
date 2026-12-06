event_inherited();

if (state == 0)
{
    if (abs(xx - xstart) < xstop)
    {
        xsp += xaccl[0];
        
        if (abs(xsp) > xspmax)
            xsp = sign(xsp) * xspmax;
    }
    else
    {
        xsp *= 0.95;
        
        if (abs(xsp) < 1)
        {
            xsp = -1 * spawnSide;
            state = 1;
        }
    }
}
else if (state == 1)
{
    statetimer += 1;
    
    if (statetimer == 30)
        scr47EnemyBullet(x, y, point_direction(x, y, oPlayer.x, oPlayer.y), 1.5, 1, 45, id);
    
    if (statetimer > 60)
        state = 2;
    
    ysp = approach(ysp, yacclmax[1], yaccl[1]);
}
else if (state == 2)
{
    ysp = approach(ysp, 0, yaccl[2]);
    xsp += xaccl[2];
}
