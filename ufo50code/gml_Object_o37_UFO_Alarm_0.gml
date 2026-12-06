if (img == 0)
{
    instance_create(x - 20, y - 20, o37_SmokePuff);
    
    if (bigSmokeTimer > 0)
        alarm[0] = 20;
    else
        alarm[0] = 100;
}
