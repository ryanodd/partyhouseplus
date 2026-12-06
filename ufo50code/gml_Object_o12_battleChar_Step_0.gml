if (shakeCount > 0)
    shakeCount -= 1;

if (invisCount > 0)
    invisCount -= 1;

if (state == 0)
{
    speed = 0;
}
else if (state == 1)
{
    hspeed = 2;
    
    if (x >= (origX + 32))
    {
        x = origX + 32;
        speed = 0;
        state = 11;
        
        if (type == 7 && useSkill)
            instance_create(x + 48, y + 20, o12_BattleFXMusicGen);
    }
}
else if (state == 11)
{
    speed = 0;
}
else if (state == 2)
{
    hspeed = -2;
    
    if (x <= origX)
    {
        x = origX;
        speed = 0;
        state = 0;
    }
}
