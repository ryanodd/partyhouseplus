if (place_meeting(x, y, oBlockPar))
{
    with (o24_Mas)
        scrSfx(soundFireHazard, 52, false, false);
    
    instance_create(x, y, o24_FireHaz);
    instance_destroy();
}
