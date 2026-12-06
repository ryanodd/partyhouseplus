if (state == 0)
{
    sine += 8;
    
    if (sine >= 360)
        sine -= 360;
    
    z += (sin(degtorad(sine)) * 0.2);
}
else if (state == 1)
{
    z -= 1.5;
    
    if (t++ >= 10)
        instance_destroy();
}
