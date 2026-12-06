function scr18_Visibility(arg0)
{
    if (arg0 == 0)
    {
        with (o18_Worm)
            visible = false;
        
        with (o18__Block)
            visible = false;
        
        with (o18_KoalaMom)
            visible = false;
        
        with (o18_KoalaDad)
            visible = false;
        
        with (o18_KoalaBaby)
            visible = false;
        
        with (o18_Tree)
            visible = false;
        
        with (o18_Frog)
            visible = false;
        
        with (o18_PlayerEdit)
            visible = false;
        
        with (o18_pEdit)
            visible = false;
        
        with (o18_Player)
            visible = false;
        
        with (o18_TileStar)
            active = false;
        
        with (oEffect)
            instance_destroy();
        
        with (o18__Game)
            visibilityTrig = false;
    }
    else
    {
        with (o18_Worm)
            visible = true;
        
        with (o18__Block)
            visible = true;
        
        with (o18_KoalaMom)
            visible = true;
        
        with (o18_KoalaDad)
            visible = true;
        
        with (o18_KoalaBaby)
            visible = true;
        
        with (o18_Frog)
            visible = true;
        
        if (o18__Game.state != GAMESTATE_CUSTOM_LEVEL_EDIT)
        {
            with (o18_Player)
                visible = true;
        }
        else
        {
            with (o18_PlayerEdit)
                visible = true;
            
            with (o18_pEdit)
                visible = true;
        }
        
        with (o18_TileStar)
            active = true;
        
        with (o18__Game)
            visibilityTrig = true;
    }
}
