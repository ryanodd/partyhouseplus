var item = instance_place(x, y, o24_Item);

if (!verify(item))
    exit;

if (!(item.init && item.canCollect))
    exit;

switch (item.type)
{
    case "SCORE":
        with (o24_Mas)
        {
            if (item.num < 2)
                scrSfx(soundItemScoreSmall, 60);
            else
                scrSfx(soundItemScoreBig, 62);
        }
        
        with (item)
        {
            global.g24_score += value[num];
            canCollect = false;
            y -= 24;
            yy = y;
            sprite_index = s24_FxScore;
            depth = -50;
            visible = true;
            t = 0;
            state = 10;
        }
        
        if (item.hubbed)
        {
            with (item.dad)
            {
                for (var i = 0; i < 3; i++)
                {
                    if (verify(witem[i]))
                    {
                        if (witem[i].type == "WEAPON")
                        {
                            with (witem[i])
                                instance_destroy();
                        }
                    }
                }
                
                instance_destroy();
            }
        }
        
        break;
    
    case "TIME":
        with (o24_Mas)
        {
            scrSfx(soundItemTime, 65);
            tTimer = 0;
        }
        
        global.g24_time = min(global.g24_time + 30, 255);
        
        with (item)
        {
            canCollect = false;
            y -= 24;
            yy = y;
            sprite_index = s24_FxTime;
            depth = -50;
            t = 0;
            state = 10;
        }
        
        break;
    
    case "BELL":
        with (o24_Mas)
            scrSfx(soundItemBellLoop, 80, true, false);
        
        var lifeItem = instance_create(camera_get_view_x(view_get_camera(0)) + 192, ((camera_get_view_y(view_get_camera(0)) + 216) - 16) + 24, o24_Item);
        lifeItem.type = "LIFE";
        
        with (item)
            instance_destroy();
        
        break;
    
    case "LIFE":
        with (o24_Mas)
        {
            mute(soundItemBellLoop);
            scrSfx(soundItemLife, 65);
        }
        
        if (global.g24_deaths > 0)
        {
            global.g24_deaths--;
            
            with (o24_Mas)
                tLifeRefill = 90;
            
            with (item)
                instance_destroy();
        }
        else
        {
            global.g24_score += 500;
            
            with (item)
            {
                canCollect = false;
                face = 1;
                y -= 24;
                yy = y;
                sprite_index = s24_FxScore;
                image_index = 2;
                image_speed = 0;
                depth = -50;
                visible = true;
                t = 0;
                state = 10;
            }
        }
        
        break;
    
    case "WEAPON":
        with (o24_Mas)
            scrSfx(soundItemWeapon, 65);
        
        weaponCurr = item.num;
        
        if (verify(o24_Mas))
        {
            o24_Mas.tWeaponGet = 90;
            o24_Mas.weaponCurr = weaponCurr;
        }
        
        with (item.dad)
        {
            for (var i = 0; i < 3; i++)
            {
                if (verify(witem[i]))
                {
                    with (witem[i])
                        instance_destroy();
                }
            }
            
            instance_destroy();
        }
        
        break;
    
    case "FROG":
        with (o24_Mas)
            scrSfx(soundItemScoreBig, 62);
        
        global.g24_score += 1000;
        
        with (item)
        {
            canCollect = false;
            face = 1;
            y -= 24;
            yy = y;
            sprite_index = s24_FxScore;
            image_index = 3;
            depth = -50;
            visible = true;
            t = 0;
            state = 10;
        }
        
        break;
    
    case "TALISMAN":
        with (o24_Mas)
            scrSfx(soundItemTalisman, 65);
        
        var _enemy = instance_create(camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) - 32, o24_eCloud);
        _enemy.visible = true;
        
        with (item)
            instance_destroy();
        
        break;
    
    case "LOTUS":
        with (o24_Mas)
            scrSfx(soundItemLotus, 65);
        
        with (oEnemy)
        {
            if (scrOnScreenEx(32))
            {
                if (soulDestroy)
                {
                    var puffx = sprite_get_width(sprite_index);
                    var puffy = sprite_get_height(sprite_index);
                    var puffnum = floor((puffx + puffy) * 0.1);
                    
                    repeat (puffnum)
                    {
                        var puffcx = (x - sprite_get_xoffset(sprite_index)) + scrIRandomRange(0, puffx);
                        var puffcy = (y - sprite_get_yoffset(sprite_index)) + scrIRandomRange(0, puffy);
                        scrFX(s24_FxSmoke, 1/3, puffcx, puffcy);
                    }
                    
                    instance_destroy();
                }
            }
        }
        
        with (item)
            instance_destroy();
        
        break;
}
