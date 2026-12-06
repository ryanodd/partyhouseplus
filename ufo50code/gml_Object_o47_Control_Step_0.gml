if (level == 0 && enemyNum == 0 && alarm[0] == 120)
    scrBGM(stageBGM[level]);

shadowflash++;
shadowflash %= 2;
roadx -= roadspeed;

if (roadx <= -240)
    roadx += 240;

if (level == 0)
{
    buildingsx -= 10;
    
    if (buildingsscrollcount < 5)
    {
        if (buildingsx <= -288)
        {
            buildingsx += 288;
            buildingsscrollcount++;
        }
    }
    
    glitterx -= 0.075;
    
    if (glitterx < -64)
        glitterx += 64;
    
    time += 0.02;
    
    if (zeppelinAppear == 1)
    {
        zeppeliny--;
        zeppelinx -= 0.25;
        
        if (zeppeliny <= -16)
        {
            if (verify(o47_Zeppelin))
                o47_Zeppelin.active = 1;
            
            zeppelinAppear = 2;
        }
    }
}
else if (level == 1)
{
    sunframe += 0.02;
    
    for (var i = 0; i < palmnum; i++)
    {
        palmx[i] -= 4.8;
        
        if (palmx[i] < -32)
        {
            palmx[i] += room_width + 64;
            palmcount++;
            palmy[i] = 110 + (sin(palmcount / 2) * 8);
        }
    }
}
else if (level == 2)
{
    sunframe += 0.03;
    
    if (instance_exists(o47_BossExplosion) && instance_exists(o47_MoonHandTop))
        moonfaceindex = 12;
}
else if (level == 4)
{
    glitterx -= (0.075 * (roadspeed * 0.1));
    
    if (glitterx < -64)
        glitterx += 64;
    
    buildingsx -= 10;
}

if (ending == 2)
{
    housex -= (roadspeed / 20);
    draw_sprite(s47_EndingHouse, 0, round(housex), housey);
    
    if (housex < 160)
        roadspeed *= 0.98;
    
    if (roadspeed <= 0.01)
    {
        endingtimer++;
        
        if (endingtimer > 120)
        {
            ending = 3;
            instance_create(0, 0, o47_EndingCut);
        }
    }
}
else if (ending == 3)
{
    scrGetInput(0);
    
    if (fire2pressed)
    {
        with (o47_EndingCut)
        {
            if (sceneindex < scenemax)
            {
                sceneindex++;
                scenetimer = 0;
            }
            else
            {
                if (verify(o47_Player))
                    scrHighscore(47, o47_Player.pscore, -1);
                
                scrExitToTitleScreen();
            }
        }
    }
}
