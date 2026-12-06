if (o12__Game.newDayPear)
    open = false;
else
    open = true;

if (activate)
{
    if (open)
    {
        str1 = scrString("cactus_get_01");
        str2 = "";
        str3 = "";
    }
    else
    {
        str1 = scrString("cactus_get_02");
        str2 = scrString("cactus_get_03");
        var _invFull = !scr12_InvAdd(item, 1);
        
        if (_invFull)
        {
            str3 = scrString("chest_open_full");
        }
        else
        {
            str3 = scrString("chest_open_item");
            o12__Game.newDayPear = false;
            open = true;
        }
    }
    
    scrDrawTextBox(str1, str2, str3);
    activate = false;
}
