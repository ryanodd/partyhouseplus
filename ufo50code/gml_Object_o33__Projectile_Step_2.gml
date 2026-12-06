scr33_EnvironmentInteractions();
mag = sqrt((vX * vX) + (vY * vY));

if (is_array(bounceList))
{
    for (var i = 0; i < array_length(bounceList); i++)
    {
        var disk = bounceList[i];
        
        if (o33_Game.player != player)
        {
            scrFX(s33_Collision, 1/3, true_round(pX + disk.pX) / 2, true_round(pY + disk.pY) / 2);
            scrFFrame(8);
        }
        else
        {
            scrFX(s33_Collision, 1/3, true_round(pX + disk.pX) / 2, true_round(pY + disk.pY) / 2);
            scrFFrame(12);
        }
    }
}
else if (instance_exists(wall) && mag >= 0.1)
{
    var bumper;
    
    if (instance_exists(wall.owner))
        bumper = wall.owner;
    else
        bumper = wall;
    
    if (bumper.object_index == o33_CrystalBig)
    {
        scrFFrame(8);
        
        with (o33_Game)
        {
            scrSfx(soundGetCrystal, 55);
            
            if (other.player == player)
                crystalTimer = CRYSTAL_COLLECT_TIME;
            
            crystals[other.player]++;
            crystalX = bumper.x + 16;
            crystalY = bumper.y + 16;
            crystalValue = 1;
            crystalTotal++;
            noCrystalMsgFlag[player] = false;
        }
        
        with (bumper)
        {
            hitTimer = 60;
            resources--;
        }
    }
    else if (bumper.object_index == o33_GoldBoulder)
    {
        scrFFrame(8);
        
        with (o33_Game)
        {
            scrSfx(soundGetGold, 55);
            
            if (other.player == player)
                goldTimer = GOLD_COLLECT_TIME;
            
            gold[other.player]++;
            goldX = bumper.x + 16;
            goldY = bumper.y + 16;
            goldValue = 1;
            goldTotal++;
        }
        
        with (bumper)
        {
            hitTimer = 60;
            resources--;
        }
    }
    else
    {
        scrFFrame(20);
    }
}

if (vX == 0 && vY == 0 && bomb)
{
    for (var i = 0; i < 360; i += 45)
    {
        var e = instance_create(true_round(pX + (dcos(i) * radius * 3)), true_round(pY + (dsin(i) * radius * 3)), o33_Explosion);
        
        with (e)
            player = other.player;
    }
    
    for (var i = 0; i < 360; i += 30)
    {
        var e = instance_create(true_round(pX + (dcos(i) * radius * 6)), true_round(pY + (dsin(i) * radius * 6)), o33_Explosion);
        
        with (e)
            player = other.player;
    }
    
    bomb = false;
}

if (vX == 0 && vY == 0 && spawn)
{
    with (o33_Game)
        scrSfx(soundFireBurst, 60, false, false);
    
    var i = scrIRandomRange(0, 30);
    
    while (i < 360)
    {
        var spawnling = instance_create(true_round(x + (dcos(i) * radius * 3)), true_round(y + (dsin(i) * radius * 3)), o33_Hazard);
        
        with (spawnling)
            image_index = other.hazType;
        
        i += 60;
    }
    
    spawn = false;
}

depth = 1500 - true_round(pY);
image_index = player - 1;
