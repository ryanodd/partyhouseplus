function scr13_Freeze()
{
    if (!verify(o13_Game))
        exit;
    
    with (o13__Character)
        scr13_FreezeObject(true);
    
    with (o13__Pickup)
        scr13_FreezeObject(true);
    
    with (o13__Thrown)
        scr13_FreezeObject(true);
    
    with (o13__Collectable)
        scr13_FreezeObject(false);
    
    with (o13_Explosion)
        scr13_FreezeObject(false);
    
    with (o13_Shrapnel)
        scr13_FreezeObject(false);
    
    with (o13_Gear)
        scr13_FreezeObject(false);
    
    with (o13_GearBG)
        scr13_FreezeObject(false);
    
    with (o13_Cow)
        scr13_FreezeObject(false);
    
    with (o13_Bullet)
        scr13_FreezeObject(false);
    
    with (o13__Destructible)
        scr13_FreezeObject(true);
    
    with (o13_WheelsLeft)
        scr13_FreezeObject(false);
    
    with (o13_WheelsRight)
        scr13_FreezeObject(false);
    
    with (o13_Horse)
        scr13_FreezeObject(false);
    
    with (oFxDummy)
    {
        if (image_speed != 0)
            oldImageSpeed = image_speed;
        
        image_speed = 0;
    }
}
