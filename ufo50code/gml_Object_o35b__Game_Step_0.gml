scrGetInput(0);
viewx = camera_get_view_x(view_get_camera(0));
viewy = camera_get_view_y(view_get_camera(0));

if (state == -2)
{
    if (miscCount > 0)
    {
        miscCount -= 1;
    }
    else
    {
        state = 2;
        
        with (o35b__Player)
        {
            state = 2;
            canMove = true;
        }
    }
}
else if (state == -3)
{
    if (miscCount > 0)
    {
        miscCount -= 1;
    }
    else
    {
        global.crashToTerminal = 3;
        scrClearCheats();
        scrExitToLibrary();
    }
}
else if (state == 2)
{
}
else if (state == 3)
{
    if (oGame.sprite_index == sFadeBlack && substate == 0)
    {
        set_view(0, 0);
        instance_create(112 + (16 * rand(0, 9)), 32 + (16 * rand(0, 9)), o35b_hackPlayer);
        event_perform(ev_other, ev_user0);
        substate = 1;
    }
}
