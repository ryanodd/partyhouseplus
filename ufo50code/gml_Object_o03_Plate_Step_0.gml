speed = min(speed, 1);

if (place_meeting(x, y, oBlockPar))
{
    with (o03_Mas)
        scrSfx(soundPlateSmash, 60, false, false);
    
    instance_destroy();
}
