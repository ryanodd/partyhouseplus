if (name == "COMMANDO 2")
{
    if (o25__Game.mapComplete[7] == 0 && global.cheatID != 1)
    {
        visible = false;
        
        for (i = 0; i < 3; i++)
        {
            obj = ant[i];
            obj.visible = false;
        }
    }
    else
    {
        visible = true;
        
        for (i = 0; i < 3; i++)
        {
            obj = ant[i];
            obj.visible = true;
        }
    }
}
