if (state == 0)
{
    if (z > 50)
        z += zsp;
    else
        state++;
}
else if (state == 1)
{
    zsp += 0.07;
    z += zsp;
    
    if (zsp > 0 && z >= 26)
    {
        z = 26;
        state++;
    }
}
else if (state == 2)
{
    if (t++ == 16)
    {
        t = 0;
        
        if (verify(oPlayer))
            scr08_enemyShoot(0, x, y, z, oPlayer.x, oPlayer.y);
        
        state = 10;
    }
}
else if (state == 10)
{
    if (t++ == 100)
    {
        if (x < 96)
            xDir = -2;
        else
            xDir = 2;
        
        state++;
    }
}
else if (state == 11)
{
    x += xDir;
    
    if (mSpeed < 2)
        mSpeed += 0.05;
    
    z += mSpeed;
    x += (mSpeed * xDir);
    
    if (z > 96)
    {
        instance_destroy();
        exit;
    }
}

event_inherited();
