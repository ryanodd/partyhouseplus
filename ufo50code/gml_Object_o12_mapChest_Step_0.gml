if (chestID == 120)
{
    if (o12__Game.story < 16)
        instance_destroy();
}

if (!open)
{
    if (o12__Game.chests[chestID] == 1)
        open = true;
}

if (activate)
{
    if (!open)
    {
        if (item == "EMPTY")
        {
            str1 = scrString("chest_empty_01");
            str2 = scrString("chest_empty_02");
            str3 = scrString("chest_empty_03");
            open = true;
            o12__Game.chests[chestID] = 1;
        }
        else if (string_char_at(item, 1) == o12__Game.MONEY_SYMBOL)
        {
            var _teeth = string_delete(item, 1, 1);
            scr12_TeethGet(real(_teeth), true);
            
            if (!visible)
                str1 = scrString("chest_open_01");
            else
                str1 = scrString("chest_open_02");
            
            str2 = string(_teeth) + " " + o12__Game.MONEY_SYMBOL;
            str3 = scrString("chest_open_teeth");
            open = true;
            o12__Game.chests[chestID] = 1;
        }
        else
        {
            var _invFull = !scr12_InvAdd(item, 1);
            
            if (!visible)
                str1 = scrString("chest_open_01");
            else
                str1 = scrString("chest_open_02");
            
            var _exclamationPoint = "!";
            
            if (global.language == global.LANG_JAPANESE)
                _exclamationPoint = "！";
            
            str2 = string(scr12_ItemGetName(item)) + _exclamationPoint;
            
            if (_invFull)
            {
                str3 = scrString("chest_open_full");
            }
            else
            {
                str3 = scrString("chest_open_item");
                open = true;
                o12__Game.chests[chestID] = 1;
            }
        }
    }
    else
    {
        if (!visible)
            str1 = scrString("chest_open_nothing");
        else
            str1 = scrString("chest_open_empty");
        
        str2 = "";
        str3 = "";
    }
    
    scrDrawTextBox(str1, str2, str3);
    activate = false;
}
