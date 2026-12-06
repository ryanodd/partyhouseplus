if (triggered)
{
    WALK_ANIM_SPEED = 10;
    
    if (verify(o51_Player) && o51_Player.x < x)
        dir = 180;
    else
        dir = 0;
    
    if (!instance_exists(oTextBox))
    {
        triggered = false;
        
        with (o51_Game)
            waiting = false;
        
        WALK_ANIM_SPEED = 20;
    }
}
