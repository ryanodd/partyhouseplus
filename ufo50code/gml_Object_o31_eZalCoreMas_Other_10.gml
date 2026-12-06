spd += 0.25;
oNum--;

if (oNum <= 12 && instance_number(o31_eZalCoreEnd) == 0)
{
    with (o31_Mas)
        scrSfx(soundZalcoreTransform, 70);
    
    state = 50;
    coreEnd = instance_create(192, 96, o31_eZalCoreEnd);
    
    with (o31_eZalCore)
    {
        t = 0;
        invincible = 2;
        stopTrig = false;
        dangerous = false;
        state = 50;
    }
}
