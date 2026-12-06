function scr44_SetupEntities(arg0, arg1, arg2)
{
    var objSetup = arg2;
    
    if (arg0 == -1)
    {
        PRICE_BUY_TOWER_LEVEL_I = 10;
        PRICE_BUY_TOWER_LEVEL_II = 10;
        PRICE_BUY_TOWER_LEVEL_III = 30;
        PRICE_SELL_TOWER_LEVEL_I = 5;
        PRICE_SELL_TOWER_LEVEL_II = 10;
        PRICE_SELL_TOWER_LEVEL_III = 25;
        PRICE_SELL_FOOD_RAW = 10;
        PRICE_SELL_FOOD_COOKED = 30;
        PRICE_DIG_BUSH = 10;
        PRICE_DIG_BOULDER = 30;
        PRICE_DIG_FIRE = 5;
        PRICE_UPGRADE_ATK_I = 30;
        PRICE_UPGRADE_ATK_II = 50;
        PRICE_UPGRADE_DIST_I = 30;
        PRICE_UPGRADE_DIST_II = 50;
    }
    else if (arg0 == 0)
    {
        if (arg1 == 1)
        {
            objSetup.damage = 10;
        }
        else if (arg1 == 2)
        {
            objSetup.sprite_index = s44_Bone2;
            
            if ((direction % 90) != 0)
                objSetup.image_index = 1;
            
            objSetup.image_angle = floor(direction / 90) * 90;
            objSetup.damage = 20;
        }
        else if (arg1 == 3)
        {
            objSetup.sprite_index = s44_Bone3;
            objSetup.damage = 30;
            objSetup.piercing = true;
        }
        
        if (weaponDist == 1)
        {
            stunCount = 20;
            objSetup.t = 16;
        }
        else if (weaponDist == 2)
        {
            stunCount = 15;
            objSetup.t = 30;
        }
        else if (weaponDist == 3)
        {
            stunCount = 10;
            objSetup.t = 40;
        }
    }
    else if (arg0 == 1)
    {
        var c = TYPE_CAVEMAN;
        reloadTime[c] = 50;
        triggerRange[c] = 3;
        enemyTrack[c] = true;
        weaponSprite[c] = s44_Bone;
        weaponPower[c] = 10;
        weaponSpeed[c] = 4;
        weaponTime[c] = 16;
        weaponSlow[c] = 0;
        c = TYPE_SPEAR_I;
        reloadTime[c] = 50;
        triggerRange[c] = 3;
        enemyTrack[c] = false;
        weaponSprite[c] = s44_Spear;
        weaponPower[c] = 30;
        weaponSpeed[c] = 4;
        weaponTime[c] = 16;
        weaponSlow[c] = 0;
        c = TYPE_SPEAR_II;
        reloadTime[c] = 50;
        triggerRange[c] = 3;
        enemyTrack[c] = false;
        weaponSprite[c] = s44_Spear;
        weaponPower[c] = 50;
        weaponSpeed[c] = 4;
        weaponTime[c] = 16;
        weaponSlow[c] = 20;
        c = TYPE_ROCK_I;
        reloadTime[c] = 25;
        triggerRange[c] = 4;
        enemyTrack[c] = true;
        weaponSprite[c] = s44_Rock;
        weaponPower[c] = 8;
        weaponSpeed[c] = 4;
        weaponTime[c] = 12;
        weaponSlow[c] = 0;
        c = TYPE_ROCK_II;
        reloadTime[c] = 15;
        triggerRange[c] = 5;
        enemyTrack[c] = true;
        weaponSprite[c] = s44_Rock2;
        weaponPower[c] = 10;
        weaponSpeed[c] = 5;
        weaponTime[c] = 13;
        weaponSlow[c] = 0;
        c = TYPE_FIREBALL_I;
        reloadTime[c] = 50;
        triggerRange[c] = 3;
        enemyTrack[c] = false;
        weaponSprite[c] = s44_Fireball2;
        weaponPower[c] = 20;
        weaponSpeed[c] = 4;
        weaponTime[c] = 16;
        weaponSlow[c] = 0;
        c = TYPE_FIREBALL_II;
        reloadTime[c] = 5;
        triggerRange[c] = 3;
        enemyTrack[c] = true;
        weaponSprite[c] = s44_Fireball;
        weaponPower[c] = 5;
        weaponSpeed[c] = 2;
        weaponTime[c] = 16;
        weaponSlow[c] = 0;
        c = TYPE_BOW;
        reloadTime[c] = 120;
        triggerRange[c] = 7;
        enemyTrack[c] = false;
        weaponSprite[c] = s44_Arrow;
        weaponPower[c] = 100;
        weaponSpeed[c] = 6;
        weaponTime[c] = 18;
        weaponSlow[c] = 0;
        c = TYPE_WHEEL;
        reloadTime[c] = 80;
        triggerRange[c] = 3;
        enemyTrack[c] = false;
        weaponSprite[c] = s44_Wheel;
        weaponPower[c] = 6;
        weaponSpeed[c] = 1;
        weaponTime[c] = 60;
        weaponSlow[c] = 20;
        c = TYPE_TAR;
        reloadTime[c] = 30;
        triggerRange[c] = 3;
        enemyTrack[c] = false;
        weaponSprite[c] = s44_TarBall;
        weaponPower[c] = 10;
        weaponSpeed[c] = 3;
        weaponTime[c] = 16;
        weaponSlow[c] = 100;
    }
    else if (arg0 == 2)
    {
        if (arg1 == TYPE_MED)
        {
            with (objSetup)
            {
                sprite_index = s44_eDino;
                maxHP = 80;
                hp = maxHP;
                armor = 0.1;
                damage = 2;
                value = 2;
            }
        }
        else if (arg1 == TYPE_FAST)
        {
            with (objSetup)
            {
                sprite_index = s44_eTiger;
                maxHP = 40;
                hp = maxHP;
                damage = 1;
                origSpeed = 2;
            }
        }
        else if (arg1 == TYPE_ARMOR)
        {
            with (objSetup)
            {
                sprite_index = s44_eArmor;
                maxHP = 120;
                hp = maxHP;
                armor = 0.8;
                damage = 2;
                origSpeed = 1;
                value = 2;
            }
        }
        else if (arg1 == TYPE_MAMMOTH)
        {
            with (objSetup)
            {
                sprite_index = s44_eMammoth;
                maxHP = 2000;
                hp = maxHP;
                armor = 0.5;
                damage = 10;
                origSpeed = 0.5;
                value = 10;
            }
        }
        else if (arg1 == TYPE_PTERO)
        {
            with (objSetup)
            {
                sprite_index = s44_ePtero;
                maxHP = 80;
                hp = maxHP;
                armor = 0.6;
                damage = 3;
                origSpeed = 0.5;
                flying = true;
            }
        }
        else if (arg1 == TYPE_SKEETER)
        {
            with (objSetup)
            {
                sprite_index = s44_eSkeeter;
                maxHP = 60;
                hp = maxHP;
                armor = 0;
                damage = 2;
                origSpeed = 1;
                flying = true;
                follow = true;
            }
        }
        else if (arg1 == TYPE_KING_TYRA)
        {
            with (objSetup)
            {
                sprite_index = s44_eKingTyra;
                maxHP = 3000;
                hp = maxHP;
                armor = 0.5;
                damage = 30;
                origSpeed = 0.5;
                value = 10;
            }
        }
        else if (arg1 == TYPE_KING_RAP)
        {
            with (objSetup)
            {
                sprite_index = s44_eKingRap;
                maxHP = 2000;
                hp = maxHP;
                damage = 15;
                origSpeed = 1;
                value = 10;
            }
        }
        else if (arg1 == TYPE_KING_STEG)
        {
            with (objSetup)
            {
                sprite_index = s44_eKingSteg;
                maxHP = 4000;
                hp = maxHP;
                armor = 1;
                damage = 20;
                origSpeed = 0.25;
                value = 10;
            }
        }
        else if (arg1 == TYPE_KING_PTERO)
        {
            with (objSetup)
            {
                sprite_index = s44_eKingPtero;
                maxHP = 2000;
                hp = maxHP;
                armor = 0.5;
                damage = 20;
                origSpeed = 0.25;
                flying = true;
                value = 10;
            }
        }
        else if (arg1 == TYPE_STEGO)
        {
            with (objSetup)
            {
                sprite_index = s44_eStego;
                maxHP = 300;
                hp = maxHP;
                armor = 0.9;
                damage = 5;
                origSpeed = 1;
                value = 5;
            }
        }
    }
}
