function scr35_FightEnd()
{
    with (o35_eProjectile)
        instance_destroy();
    
    with (oFX_TimedSprite)
        instance_destroy();
    
    var _str = scrStringFormatExt("battle_finish", 28, 3, essenceGained);
    
    if (fightReward == -1)
    {
        if (essenceGained > 0)
            scrDrawTextBoxEx(global.g35_tx, global.g35_ty, 240, scrDrawTextBoxGetHeight(_str, 32, 16, 3), -10, _str[0], _str[1], _str[2]);
    }
    else
    {
        var _inv = ds_map_find_value(myInventory, "ITEM_LIST");
        var _traits = scr35_EquipmentTraits(fightReward);
        
        if (scr35_PlayerHasItem(fightReward, 1, 1))
        {
            var _lootstr = "battle_loot_normal";
            
            if (_traits[1] == 1)
                _lootstr = "battle_loot_armor";
            
            var _str2 = scrStringFormatExt(_lootstr, 28, 3, _traits[0]);
            
            if (essenceGained > 0)
                scrDrawTextBoxEx(global.g35_tx, global.g35_ty, 240, max(scrDrawTextBoxGetHeight(_str, 32, 16, 3), scrDrawTextBoxGetHeight(_str2, 32, 16, 3)), -10, _str[0], _str[1], _str[2], _str2[0], _str2[1], _str2[2]);
            else
                scrDrawTextBoxEx(global.g35_tx, global.g35_ty, 240, max(scrDrawTextBoxGetHeight(_str, 32, 16, 3), scrDrawTextBoxGetHeight(_str2, 32, 16, 3)), -10, _str2[0], _str2[1], _str2[2]);
        }
        else
        {
            var _str2 = string_line_breaks(scrStringFormat(scrString("battle_loot_full"), _traits[0]), 24, 3);
            
            if (essenceGained > 0)
                scrDrawTextBoxEx(global.g35_tx, global.g35_ty, 240, max(scrDrawTextBoxGetHeight(_str, 32, 16, 3), scrDrawTextBoxGetHeight(_str2, 32, 16, 3)), -10, _str[0], _str[1], _str[2], _str2[0], _str2[1], _str2[2]);
            else
                scrDrawTextBoxEx(global.g35_tx, global.g35_ty, 240, max(scrDrawTextBoxGetHeight(_str, 32, 16, 3), scrDrawTextBoxGetHeight(_str2, 32, 16, 3)), -10, _str2[0], _str2[1], _str2[2]);
            
            with (instance_create(0, 0, o35_DroppedItem))
            {
                ox = o35_Game.pX;
                oy = o35_Game.pY;
                itemIs = o35_Game.fightReward;
                itemTraits = scr35_EquipmentTraits(itemIs);
                itemName = itemTraits[0];
                itemCount = 1;
                interactName[0] = scrStringFormat(scrString("item_take"), itemName);
            }
        }
    }
    
    essence += essenceGained;
    fightReward = -1;
    
    with (o35_Player)
    {
        tiredCount = 0;
        state = UnknownEnum.Value_m2;
    }
    
    gameState = UnknownEnum.Value_0;
}

enum UnknownEnum
{
    Value_m2 = -2,
    Value_0 = 0
}
