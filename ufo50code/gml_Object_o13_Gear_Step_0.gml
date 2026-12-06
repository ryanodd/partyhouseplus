if (frozen)
    exit;

event_inherited();

if (opening)
{
    if (!soundTrig)
    {
        with (o13_Game)
            scrSfx(soundGearTurn, 60);
        
        with (o13_Gear)
            soundTrig = true;
    }
    
    image_speed = 0.2;
    
    if ((image_index + image_speed) >= 4)
    {
        instance_create(x, y, o13_GearBG);
        instance_destroy();
    }
}
