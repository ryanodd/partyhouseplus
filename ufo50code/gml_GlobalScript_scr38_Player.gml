function scr38_Player()
{
    if (global.g38_item[ITEM_STAR_MAGNET])
    {
        var starM = collision_rectangle(x - 32, y - 32, x + 32, y + 32, o38_Star, 0, 0);
        
        if (verify(starM))
            starM.track = true;
    }
    
    var star = instance_place(x, y, o38_Star);
    
    if (verify(star))
    {
        with (o38_Mas)
        {
            if (starCount < 10)
            {
                scrSfx(soundCollectStar, 60);
                starCount++;
                
                if (starCount == 9)
                {
                    with (o38_Star)
                    {
                        bigStar = true;
                        sprite_index = s38_StarBig;
                    }
                }
                
                with (star)
                {
                    var _fuelAdd;
                    
                    if (!bigStar)
                        _fuelAdd = 100;
                    else
                        _fuelAdd = 200;
                    
                    scr38_ResourceGet(1, _fuelAdd);
                    var _dir = scrChoose(45, 135);
                    
                    for (var i = 0; i < 3; i++)
                    {
                        _dir += 120;
                        var _x = round(x + lengthdir_x(8, _dir));
                        var _y = round(y + lengthdir_y(8, _dir));
                        var mnstar = instance_create(_x, _y, o38_StarMini);
                        mnstar.direction = _dir;
                    }
                }
                
                if (starCount == 10)
                {
                    muteBGM();
                    stateBGM = 2;
                    scrSfx(soundBreakStarSeal, 85);
                    tEnd = 1800;
                    screenshake = 120;
                    
                    with (o38_Star)
                    {
                        sprite_index = s38_CoinMid;
                        image_index = 0;
                        image_speed = 0.2;
                    }
                    
                    with (o38_Door)
                        event_user(0);
                    
                    with (o38_DoorGoal)
                    {
                        open = true;
                        image_index = 1;
                    }
                    
                    with (o38_Egg)
                    {
                        image_index = 1;
                        var fx = scrFX(s38_Circle, 0.5, x - 8, y - 8);
                        fx.depth = 0;
                        instance_create(x, y, o38_eEgger);
                    }
                    
                    with (o38_TimeRing)
                    {
                        state = 1;
                        visible = true;
                    }
                }
            }
            else
            {
                scrSfx(soundCollectCoinBig, 35);
                scr38_ResourceGet(0, 25);
            }
        }
        
        with (star)
            instance_destroy();
    }
    
    var coin = instance_place(x, y, o38_Coin);
    
    if (verify(coin))
    {
        with (o38_Mas)
            scrSfx(soundCollectCoin[scrIRandomRange(0, 2)], 30);
        
        scr38_ResourceGet(0, 5);
        
        with (coin)
            instance_destroy();
    }
    
    var tring = instance_place(x, y, o38_TimeRing);
    
    if (verify(tring))
    {
        if (tring.state == 1)
        {
            with (o38_Mas)
                scrSfx(soundCollectTimeRing, 35);
            
            tring.image_index = 0;
            tring.image_speed = 0.5;
            tring.t = 120;
            tring.state = 2;
            scr38_ResourceGet(1, 200);
            
            with (o38_Mas)
                tEndFreeze = 120;
        }
    }
}
