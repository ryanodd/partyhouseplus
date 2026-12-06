if (sprite_index == sPet_ItemSun && (global.libraryBG == 7 || global.libraryBG == 8))
{
    sprite_index = sPet_ItemSunMoon;
}
else if (sprite_index == sPet_ItemSunMoon && global.libraryBG != 7 && global.libraryBG != 8)
{
    sprite_index = sPet_ItemSun;
    image_index = 0;
}

if (z > 0)
{
    z -= zVel;
    
    if (zVel < zVelMax)
        zVel += zGrav;
    
    if (z <= 0)
    {
        z = 0;
        zVel = 0;
    }
}
