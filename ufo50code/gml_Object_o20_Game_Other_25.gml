if (subState == 0)
{
    subState = 1;
    
    if (points[0] >= POINT_GOAL_2P)
        endCondition = 0;
    else
        endCondition = 1;
    
    with (o20_Hunter)
    {
        if (controller == other.endCondition)
        {
            if (controller == 0)
                sprite_index = s20_HunterCelebrating;
            else if (controller == 1)
                sprite_index = s20_HunterCelebrating2;
            
            image_speed = 0.1;
        }
    }
    
    var str = scrStringExt("multiplayer_win", endCondition + 1, 24, 0);
    str = string_replace(str, "*", string(endCondition + 1));
    scrMessageSet(str);
    msgInputs = false;
}

if (subState == 1)
{
    if (textMessagePos >= textMessageLength && fire2pressed)
        scrExitToTitleScreen();
}
