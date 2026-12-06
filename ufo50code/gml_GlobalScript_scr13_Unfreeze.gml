function scr13_Unfreeze()
{
    with (o13_Game)
    {
        freezeFrame = 0;
        dontFreeze = -4;
        blackScreen = false;
        
        with (o13__Character)
            scr13_UnfreezeObject(true);
        
        with (o13__Pickup)
            scr13_UnfreezeObject(true);
        
        with (o13__Thrown)
            scr13_UnfreezeObject(true);
        
        with (o13__Collectable)
            scr13_UnfreezeObject(false);
        
        with (o13_Explosion)
            scr13_UnfreezeObject(false);
        
        with (o13_Shrapnel)
            scr13_UnfreezeObject(false);
        
        with (o13_Gear)
            scr13_UnfreezeObject(false);
        
        with (o13_GearBG)
            scr13_UnfreezeObject(false);
        
        with (o13_Cow)
            scr13_UnfreezeObject(false);
        
        with (o13_Bullet)
            scr13_UnfreezeObject(false);
        
        with (o13__Destructible)
            scr13_UnfreezeObject(true);
        
        with (o13_WheelsLeft)
            scr13_UnfreezeObject(false);
        
        with (o13_WheelsRight)
            scr13_UnfreezeObject(false);
        
        with (o13_Horse)
            scr13_UnfreezeObject(false);
        
        with (oFxDummy)
            image_speed = oldImageSpeed;
    }
}
