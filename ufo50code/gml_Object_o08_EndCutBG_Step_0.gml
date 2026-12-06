if (state == 1)
{
    if (miscCount > 0)
    {
        miscCount -= 1;
    }
    else
    {
        sprite_index = s08_EndCut02;
        image_index = 0;
        
        with (instance_create(x - 64, y + 24, o08_EndCutUfo))
            sprite_index = s08_EndCutUfo2;
        
        instance_create(x - 32, y + 48, o08_EndCutUfo);
        state = 2;
    }
}
else if (state == 3)
{
    if (miscCount > 0)
    {
        miscCount -= 1;
    }
    else
    {
        with (o08_EndCutUfo)
            instance_destroy();
        
        sprite_index = s08_EndCut03;
        image_index = 0;
        state = 4;
    }
}
else if (state == 5)
{
    if (miscCount > 0)
    {
        miscCount -= 1;
    }
    else
    {
        sprite_index = s08_EndCut04;
        image_index = 0;
        state = 6;
    }
}
else if (state == 7)
{
    if (!instance_exists(oDCut))
    {
        if (miscCount > 0)
        {
            miscCount -= 1;
        }
        else
        {
            with (o08_Mas)
            {
                scrBGM(bgm08_results);
                state = GAMESTATE_RESULTS;
            }
            
            with (o08_EndCutFG)
                instance_destroy();
            
            instance_destroy();
        }
    }
}
