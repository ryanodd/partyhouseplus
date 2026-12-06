if (o10_Game.currFuel < 1)
{
    if (o10_Game.fuelTanks > 1)
    {
        if (!fuel_alert && o10_Game.fuelTanks <= (2 + (room == rm10_SubHunt2) + ((room == rm10_SubHunt3) * 2)))
        {
            scrSfx(sfx_powerup02, 70);
            scrTextPopup(x, y, scrString("fuel_low"), 60);
            scr10_DrPopup(scrStringSplit("fuel_low_dialog1", 30, 2), UnknownEnum.Value_6, -1, false);
            scr10_DrPopup(scrStringSplit("fuel_low_dialog2", 30, 2), UnknownEnum.Value_3, -1, false);
            fuel_alert = true;
        }
        
        o10_Game.fuelTanks -= 1;
        
        if (o10_Game.currFuel <= -1)
            o10_Game.currFuel += o10_Game.fuelMax;
        else
            o10_Game.currFuel = o10_Game.fuelMax;
    }
    else
    {
        if (global.g10_bosslightExists)
        {
            o10_Game.currFuel = 1;
            global.g10_playerIsDead = false;
            exit;
        }
        
        global.g10_playerIsDead = true;
        
        if (alarm[10] == -1 && state != -99)
        {
            scrTextPopup(x, y, scrString("fuel_out"), 60);
            blink = 100;
            hurt = 100;
            alarm[11] = 4;
            alarm[10] = 100;
            scr10_DrPopup(scrStringSplit("fuel_out_dialog", 30, 2), UnknownEnum.Value_4, -1, true);
        }
    }
}

enum UnknownEnum
{
    Value_3 = 3,
    Value_4,
    Value_6 = 6
}
