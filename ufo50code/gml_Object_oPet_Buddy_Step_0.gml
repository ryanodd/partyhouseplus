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
    
    if (bgZ != 0)
    {
        bgZ += bgZVel;
        bgZVel += 0.5;
        
        if (bgZVel > 0 && bgZ >= 0)
        {
            bgZ = 0;
            bgZVel = 0;
        }
    }
}

scrRunStateMachine();
