function scr36_LuckPushingAI()
{
    if (totalTrouble == (TROUBLE_THRESHOLD - 1))
    {
        var totalDeckValue = 0;
        
        for (var i = 0; i < ds_list_size(draw_pile); i++)
            totalDeckValue += (ds_list_find_value(draw_pile, i).money + ds_list_find_value(draw_pile, i).popularity + (2.5 * ds_list_find_value(draw_pile, i).dancer));
        
        var expectedDeckValue = totalDeckValue / ds_list_size(draw_pile);
        var totalPartyValue = 0;
        
        for (var i = 0; i < ds_list_size(party); i++)
            totalPartyValue += (ds_list_find_value(party, i).money + ds_list_find_value(party, i).popularity + (2.5 * ds_list_find_value(party, i).dancer));
        
        if (totalPartyValue == 0)
            totalPartyValue = 0.001;
        
        var payOut = expectedDeckValue / totalPartyValue;
        var totalDeckTrouble = 0;
        
        for (var i = 0; i < ds_list_size(draw_pile); i++)
            totalDeckTrouble += ds_list_find_value(draw_pile, i).troublemaker;
        
        var totalDeckNotTrouble = ds_list_size(draw_pile) - totalDeckTrouble;
        
        if (totalDeckNotTrouble == 0)
            totalDeckNotTrouble = 0.001;
        
        var odds = totalDeckTrouble / totalDeckNotTrouble;
        
        if (payOut > odds)
            fire2pressed = true;
        else
            fire1pressed = true;
    }
    else
    {
        fire2pressed = true;
    }
}
