with (o35_Game)
{
    if (essence >= other.sitCost)
    {
        muteBGM();
        stateBGM = 0;
        scrSfx(soundThroneActivate, 80);
        throneSit = other.id;
        essence -= other.sitCost;
        inventorySelect = 0;
        gameState = UnknownEnum.Value_6;
        sitScene = 0;
        sitSceneLerp = 0;
        
        if (other.throneUse == 0)
        {
            playerLevel += 1;
        }
        else
        {
            statSTR = 5;
            statCON = 5;
            statWIS = 5;
            stamMax = 32 + ((statCON - 5) * 5);
            stam = stamMax;
            mpMax = 32 + ((statWIS - 5) * 5);
            mp = mpMax;
            other.sitPoints = playerLevel * 3;
        }
    }
    else
    {
        gameState = UnknownEnum.Value_0;
        var _d1 = scrStringSplit("throne_sit_need_essence1", 26, 3);
        var _d2 = scrStringFormatExt("throne_sit_need_essence2", 26, 3, other.sitCost);
        scrDrawTextBoxEx(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, 64, -10, _d1[0], _d1[1], _d1[2], _d2[0], _d2[1], _d2[2]);
        other.interactName[0] = scrStringFormat(scrString("throne_sit_prompt"), other.sitCost);
    }
}

used = true;

enum UnknownEnum
{
    Value_0,
    Value_6 = 6
}
