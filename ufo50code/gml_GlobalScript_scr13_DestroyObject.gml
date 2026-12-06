function scr13_DestroyObject()
{
    if (!verify(o13_Game))
        exit;
    
    if (objVolatile)
    {
        with (o13_Game)
            scrSfx(soundExplosionBig, 80);
        
        scr13_SpookCows(x + 8, y + 8);
        scr13_AlertOfficers(id, x + 8, y + 8, OFFICER_HEARING_RANGE);
        
        for (var i = -32; i <= 32; i += 16)
        {
            for (var j = -32; j <= 32; j += 16)
            {
                var explosion = instance_create(x + i, y + j, o13_Explosion);
                
                if (i > 0)
                    explosion.blastDir = RIGHT;
                else if (i < 0)
                    explosion.blastDir = LEFT;
                else
                    explosion.blastDir = scrChoose(LEFT, RIGHT);
            }
        }
        
        with (o13_Game)
            screenShake = 16;
    }
    else if (scrOnScreenEx(0))
    {
        with (o13_Game)
            scrSfx(soundObjectBreak[scrIRandomRange(0, 2)], 50);
    }
    
    if (objPowerUpType)
    {
        var pu = instance_create(x, y, o13_PowerUp);
        pu.image_index = objPowerUpType;
        
        if (onTracks)
        {
            pu.deltaX -= o13_Game.trainSpeed;
            pu.deltaY = 0;
            pu.gravityOn = false;
            pu.onTracks = true;
        }
    }
    
    if (objHasMoney != 0)
    {
        if (objHasMoney < 0)
        {
            if (abs(objHasMoney) >= 1)
            {
                var coin = instance_create(x + 4, y + 4, o13_Coin);
                scrJPlat_Accelerate(coin, -1, 0, 1, 0);
            }
            
            if (abs(objHasMoney) >= 2)
            {
                var coin = instance_create(x + 4, y + 4, o13_Coin);
                scrJPlat_Accelerate(coin, 1, 0, 1, 0);
            }
            
            if (abs(objHasMoney) >= 3)
            {
                var coin = instance_create(x + 4, y + 4, o13_Coin);
                scrJPlat_Accelerate(coin, -0.5, 0, 1, 0);
            }
            
            if (abs(objHasMoney) >= 4)
            {
                var coin = instance_create(x + 4, y + 4, o13_Coin);
                scrJPlat_Accelerate(coin, 0.5, 0, 1, 0);
            }
        }
        else
        {
            if (abs(objHasMoney) >= 1)
            {
                var coin = instance_create(x + 4, y + 4, o13_Coin);
                scrJPlat_Accelerate(coin, -3, -3, 1, 0);
                
                if (onTracks)
                    coin.deltaX -= o13_Game.trainSpeed;
            }
            
            if (abs(objHasMoney) >= 2)
            {
                var coin = instance_create(x + 4, y + 4, o13_Coin);
                scrJPlat_Accelerate(coin, 3, -3, 1, 0);
                
                if (onTracks)
                    coin.deltaX -= o13_Game.trainSpeed;
            }
            
            if (abs(objHasMoney) >= 3)
            {
                var coin = instance_create(x + 4, y + 4, o13_Coin);
                scrJPlat_Accelerate(coin, -2, -4, 1, 0);
                
                if (onTracks)
                    coin.deltaX -= o13_Game.trainSpeed;
            }
            
            if (abs(objHasMoney) >= 4)
            {
                var coin = instance_create(x + 4, y + 4, o13_Coin);
                scrJPlat_Accelerate(coin, 2, -4, 1, 0);
                
                if (onTracks)
                    coin.deltaX -= o13_Game.trainSpeed;
            }
        }
    }
    
    if (objHasMoney <= 0)
        scr13_CreateShrapnel(x + 8, y + 8, objShrapnelSprite, 4);
    
    instance_destroy();
}
