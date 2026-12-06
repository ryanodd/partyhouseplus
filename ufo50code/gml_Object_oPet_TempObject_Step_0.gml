if (z > 0)
{
    z -= zVel;
    
    if (zVel < zVelMax)
        zVel += zGrav;
    
    if (z <= 0)
    {
        z = 0;
        zVel = 0;
    }
}

if (life > 0)
    life -= 1;
else
    instance_destroy();

if (life <= floor(lifeMax * 0.2))
    blinkOn = floor(life / 20) % 2;
