if (frozen)
    exit;

if (closing)
{
    if (!soundTrig)
    {
        with (o13_Game)
            scrSfx(soundGearTurn, 60);
        
        with (o13_GearBG)
            soundTrig = true;
    }
    
    image_speed = -0.2;
    
    if ((image_index - image_speed) <= 1)
    {
        var newGear = instance_create(x, y, o13_Gear);
        var crush = instance_place(x, y, o13__Character);
        
        with (crush)
        {
            if (hp > 0)
                scr13_TakeDamage(5, x - (other.x + 8), -4);
        }
        
        crush = instance_place(x, y, o13__Thrown);
        
        with (crush)
            scr13_DestroyObject();
        
        crush = instance_place(x, y, o13__Pickup);
        
        with (crush)
            scr13_DestroyObject();
        
        var cow = instance_place(x, y, o13_Cow);
        
        if (verify(cow))
        {
            scr13_CreateShrapnel(x + 8, y + 8, SHRAPNEL_METAL, 4);
            
            with (newGear)
                instance_destroy();
        }
        
        instance_destroy();
    }
}
