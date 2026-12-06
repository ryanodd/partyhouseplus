if (substate == 0)
{
    substate = 1;
    scrSfx(sfx_warn00, 50);
    
    with (o14_Hand)
        visible = false;
    
    set_view(1536, 0);
}

if (fire2pressed)
    scr14_ChangeState(STATE_RACE_NEWS);
