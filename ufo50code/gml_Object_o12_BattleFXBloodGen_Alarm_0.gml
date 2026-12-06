var _drop = instance_create(x + scrIRandomRange(-16, 16), y, o12_BattleFXBlood);

if (genUp)
{
    with (_drop)
        vspeed = -1;
    
    alarm[0] = bloodSpeed;
}
else
{
    with (_drop)
        vspeed = 1;
    
    alarm[0] = bloodSpeed * 2;
}
