if (state == 0)
{
    if (stateShoot == 0)
    {
        if (global.g24_deaths >= 4)
            stateShoot++;
    }
    else
    {
        if (scrOnScreenEx(-16))
        {
            if (tShoot++ >= 300)
            {
                tShoot = scrChoose(0, 30, 60, 210);
                
                if (instance_number(o24_eFlameshot) < 3)
                {
                    if (mode == 0 && instance_exists(o24_Player))
                    {
                        var bdir = point_direction(x + 8, y, o24_Player.x, o24_Player.y + 16);
                        bdir = round(bdir / 15) * 15;
                        var bul = instance_create(x + 8, y, o24_eFlameshot);
                        bul.direction = bdir + (scrIRandomRange(-4, 4) * 5);
                        bul.visible = true;
                    }
                    else if (instance_exists(o24_PlayerSoul))
                    {
                        var bdir = point_direction(x + 8, y, o24_PlayerSoul.x, o24_PlayerSoul.y);
                        bdir = round(bdir / 15) * 15;
                        var bul = instance_create(x + 8, y, o24_eFlameshot);
                        
                        with (bul)
                            activeState = STATE_FROZEN_ACTIVE;
                        
                        bul.direction = bdir + (scrIRandomRange(-4, 4) * 5);
                        bul.sprite_index = s24_eFlameshotB;
                        bul.depth = -110;
                        bul.visible = true;
                    }
                }
            }
        }
        
        if (global.g24_deaths < 4)
        {
            tShoot = 0;
            stateShoot = 0;
        }
    }
}

if (state == 1)
{
    if (t-- <= 0)
    {
        t = 1;
        var fx = instance_create(x + 8 + xF[step], y + 16 + yF[step], o24_FxFire);
        fx.dir = 0;
        
        if (step++ >= 3)
        {
            var n = 1;
            
            if (item == 60)
                n = 3;
            
            repeat (n)
            {
                var itemSpawn;
                
                if (item != 40)
                {
                    itemSpawn = instance_create(x + 8, y + 8, o24_Item);
                    itemSpawn.state = 20;
                }
                
                switch (item)
                {
                    case 0:
                        itemSpawn.type = "SCORE";
                        itemSpawn.num = 0;
                        break;
                    
                    case 1:
                        itemSpawn.type = "SCORE";
                        itemSpawn.num = 1;
                        break;
                    
                    case 2:
                        itemSpawn.type = "SCORE";
                        itemSpawn.num = 2;
                        break;
                    
                    case 3:
                        itemSpawn.type = "SCORE";
                        itemSpawn.num = 3;
                        break;
                    
                    case 4:
                        itemSpawn.type = "SCORE";
                        itemSpawn.num = 4;
                        break;
                    
                    case 10:
                        itemSpawn.type = "TIME";
                        break;
                    
                    case 20:
                        itemSpawn.type = "BELL";
                        break;
                    
                    case 30:
                        itemSpawn.type = "EGG";
                        break;
                    
                    case 40:
                        instance_create(x + 8, y + 8, o24_ItemWeaponHub);
                        break;
                    
                    case 60:
                        itemSpawn.type = "FROG";
                        break;
                    
                    case 70:
                        itemSpawn.type = "TALISMAN";
                        break;
                    
                    case 80:
                        itemSpawn.type = "LOTUS";
                        break;
                }
            }
            
            instance_destroy();
        }
    }
}
