if (!wasEncountered)
{
    wasEncountered = true;
    o35_Game.redKnightEncounters++;
}

event_user(1);

with (o35_Game)
{
    var _k = 0;
    
    for (var i = 0; i < (interactSelect + 1); i++)
    {
        var _obj = ds_list_find_value(interactList, i);
        
        if (_obj == other.id)
        {
            if (i > 0 && _obj == ds_list_find_value(interactList, i - 1))
                _k++;
        }
    }
    
    switch (_k)
    {
        case 0:
            gameState = UnknownEnum.Value_0;
            
            if (other.dialogOption == 2 && other.talkMode == 2 && redKnightFavor > 1 && redKnightAngered == 0 && !redCoinReceived)
            {
                var _str1 = scrStringFormatExt(other.dialog[min(other.talkMode, array_length(other.dialog) - 1)], 26, 3);
                var _str2 = scrStringFormatExt("redknight_gift_dialog_2b", 26, 3, scrString("item_redcoin"));
                scrDrawTextBoxEx(global.g35_tx, global.g35_ty, 240, max(scrDrawTextBoxGetHeight(_str1, 32, 16, 3), scrDrawTextBoxGetHeight(_str2, 32, 16, 3)), -10, _str1[0], _str1[1], _str1[2], _str2[0], _str2[1], _str2[2]);
                scr35_PlayerHasItem(UnknownEnum.Value_49, 1, 1);
            }
            else if (isHonorable && !starSwordKnown)
            {
                var _str1 = scrStringFormatExt("redknight_gift_redstar_1", 26, 3);
                var _str2 = scrStringFormatExt("redknight_gift_redstar_2", 26, 3);
                var _str3 = scrStringFormatExt("redknight_gift_redstar_3", 26, 3);
                scrDrawTextBoxEx(global.g35_tx, global.g35_ty, 240, 64, -10, _str1[0], _str1[1], _str1[2], _str2[0], _str2[1], _str2[2], _str3[0], _str3[1], _str3[2]);
                scr35_PlayerHasItem(UnknownEnum.Value_12, 1, 1);
            }
            else
            {
                scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, other.dialog[min(other.talkMode, array_length(other.dialog) - 1)]);
                other.talkMode = min(other.talkMode + 1, 3);
            }
            
            break;
        
        case 1:
            gameState = UnknownEnum.Value_0;
            
            if (redKnightAngered <= 0)
            {
                var _str1 = scrStringSplit("redknight_nofight_1", 26, 3);
                var _str2 = scrStringSplit("redknight_nofight_2", 26, 3);
                scrDrawTextBoxEx(global.g35_tx, global.g35_ty, 240, max(scrDrawTextBoxGetHeight(_str1, 32, 16, 3), scrDrawTextBoxGetHeight(_str2, 32, 16, 3)), -10, _str1[0], _str1[1], _str1[2], _str2[0], _str2[1], _str2[2]);
                instance_destroy(other.id);
                
                with (instance_create(room_width * 0.5, (room_height * 0.5) + 26, oFX_TimedSprite))
                {
                    sprite_index = s35_fpElement;
                    image_index = 86;
                    flicker = true;
                    alarm[10] = 60;
                }
                
                redKnightAngered = 2;
            }
            
            break;
    }
}

used = true;

enum UnknownEnum
{
    Value_0,
    Value_12 = 12,
    Value_49 = 49
}
