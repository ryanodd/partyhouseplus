if (level == 0)
{
    for (var i = 0; i <= 7; i++)
    {
        draw_sprite(s47_CloudHorizon, 0, i * 80, 128);
        draw_sprite(s47_GlitterHorizon, glitterindex, glitterx + (i * 64), 128);
    }
    
    draw_sprite(s47_ZeppelinBG, 0, zeppelinx, zeppeliny + (sin(time) * 2));
    
    for (var i = 0; i <= 2; i++)
        draw_sprite(s47_Buildings, level, buildingsx + (288 * i), room_height + 16);
}
else if (level == 1)
{
    draw_sprite(s47_SunsetSun, floor(sunframe), 192, 128);
    
    for (var i = 0; i < palmnum; i++)
        draw_sprite(s47_PalmTree, 0, palmx[i], palmy[i]);
}
else if (level == 2)
{
    draw_sprite(s47_MoonFace, moonfaceindex, 342, 32);
    draw_sprite(s47_MoonLight, sunframe, 322, 128);
}
else if (level == 3)
{
}
else if (level == 4)
{
    for (var i = 0; i <= 7; i++)
    {
        draw_sprite(s47_CloudHorizon, 0, i * 80, 128);
        draw_sprite(s47_GlitterHorizon, glitterindex, glitterx + (i * 64), 128);
    }
    
    if (ending == 2)
        draw_sprite(s47_EndingHouse, 0, floor(housex), housey);
}

for (var i = 0; i <= 3; i++)
    draw_sprite(s47_RoadNew, level, roadx + (240 * i), room_height);

if (!shadowflash)
{
    scr47DrawShadow(o47_eBullet, 0);
    scr47DrawShadow(o47_CreditCoin, 1);
    
    if (level == 0)
    {
        scr47DrawShadow(o47_Drone, 1);
        scr47DrawShadow(o47_Truck1, 1);
    }
    else if (level == 1)
    {
        scr47DrawShadow(o47_BouncyBalls, 1);
        scr47DrawShadow(o47_NeoCubey, 1);
        scr47DrawShadow(o47_RollingBox, 1);
        
        with (o47_BossSphere)
            draw_sprite(s47_Shadow, 2, x, 172);
    }
    else if (level == 2)
    {
        scr47DrawShadow(o47_Gabumon, 1);
        scr47DrawShadow(o47_Magnen, 1);
        scr47DrawShadow(o47_Dossun, 1);
        
        with (o47_MoonHandTop)
            draw_sprite(s47_Shadow, 2, x, 172);
    }
    else if (level == 3)
    {
        scr47DrawShadow(o47_Kuragesan, 1);
        scr47DrawShadow(o47_JetPiranha, 1);
        scr47DrawShadow(o47_SharkTooth, 1);
    }
}
