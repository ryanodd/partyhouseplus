var _remove = false;

switch (ds_map_find_value(o35_Game.myInventory, "ACCESSORY"))
{
    case UnknownEnum.Value_41:
        with (o35__Enemy)
        {
            if (inForeground)
            {
                var _dmg = 30 + ((o35_Game.statSTR - 5) * 2);
                
                if (armored)
                    _dmg = 2;
                
                hp = max(hp - _dmg, 0);
                scrDrawTextBoxStringFormat(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "item_tusk_action", name, _dmg);
                state = UnknownEnum.Value_4;
                stunCount = stunCountShort;
                sprite_index = spriteHurt;
                animState = 0;
                animCount = 10;
                break;
            }
        }
        
        _remove = true;
        break;
    
    case UnknownEnum.Value_45:
        with (instance_create(x, y, o35_pThrownObj))
        {
            vspd = -6;
            hspd = scrRandomRange(-2, 2);
            bounceOffBottom = 10;
            bounceCountMax = 10;
            attackPow = 10;
            sprite_index = s35_pThrownHardSkull;
        }
        
        _remove = true;
        scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "item_hard_skull_action");
        break;
    
    case UnknownEnum.Value_44:
        with (instance_create(x, y, o35_pThrownObj))
        {
            vspd = -6;
            hspd = scrRandomRange(-2, 2);
            attackPow = 8;
            canStun = true;
            isCritical = true;
            sprite_index = s35_pThrownSlimeSkull;
        }
        
        _remove = true;
        scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "item_slime_skull_action");
        break;
    
    case UnknownEnum.Value_46:
        with (instance_create(x, y, o35_pThrownObj))
        {
            vspd = -6;
            hspd = scrRandomRange(-2, 2);
            bounceOffBottom = 10;
            bounceCountMax = 99;
            attackPow = 2;
            sprite_index = s35_pThrownBall;
        }
        
        _remove = true;
        scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "item_ball_action");
        break;
    
    case UnknownEnum.Value_47:
        with (o35__Enemy)
        {
            isPoisoned = 30;
            break;
        }
        
        scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "item_poison_sac_action");
        _remove = true;
        break;
    
    case UnknownEnum.Value_52:
        scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "item_combat_larva_action");
        
        with (instance_create(x, y, o35_pThrownObj))
        {
            vspd = -6;
            hspd = scrRandomRange(-2, 2);
            slideNear = true;
            bounceOffBottom = 9999;
            bounceCountMax = 9999;
            attackPow = 10;
            sprite_index = s35_pThrownLarva;
        }
        
        break;
    
    case UnknownEnum.Value_53:
        scrDrawTextBoxStringFormat(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "item_combat_bug_action");
        
        with (instance_create(x, 264, o35_Player))
        {
            mainBody = true;
            mainReplacer = true;
            state = UnknownEnum.Value_m1;
            sprite_index = s35_CombatBug;
            alarm[2] = -1;
            o35_Game.attackPow = 10;
            o35_Game.attackPowCrit = 25;
            myDefense = 4;
            hopCountMax = 12;
            hasShield = true;
            shieldDura = 99999;
            doItems = false;
        }
        
        o35_Game.combatStartHp = o35_Game.hp;
        o35_Game.hp = o35_Game.bugLife;
        state = UnknownEnum.Value_m3;
        break;
}

if (_remove)
{
    with (o35_Game)
    {
        var _inv = ds_map_find_value(myInventory, "ITEM_LIST");
        var _eq = ds_map_find_value(myInventory, "EQUIPPED_SELECTION");
        ds_list_delete(_inv, _eq[3]);
        
        if (_eq[0] > _eq[3])
            _eq[0]--;
        
        if (_eq[1] > _eq[3])
            _eq[1]--;
        
        if (_eq[2] > _eq[3])
            _eq[2]--;
        
        _eq[3] = -1;
        ds_map_replace(myInventory, "ACCESSORY", -1);
        ds_map_replace(myInventory, "EQUIPPED_SELECTION", _eq);
    }
}
else if (state == UnknownEnum.Value_m1)
{
    state = UnknownEnum.Value_0;
}

enum UnknownEnum
{
    Value_m3 = -3,
    Value_m1 = -1,
    Value_0,
    Value_4 = 4,
    Value_41 = 41,
    Value_44 = 44,
    Value_45,
    Value_46,
    Value_47,
    Value_52 = 52,
    Value_53
}
