if (substate == 0)
{
    substate = 1;
    scrTransition(13, 16, global.palette[16], -1, 1);
    
    with (o14_Hand)
        visible = false;
    
    set_view(768, 0);
    newsHeadline = scrString("game_over_head");
    newsBody = scrString("game_over_body");
    newsSprite = s14_NewsImages;
    newsImage = 1;
    newsWidth = 336;
}

if (substate == 1)
{
    scrSfxLoop(sfx_speak_loop00, 70);
    
    with (o14_NewsAnchor)
        image_speed = 0.2;
    
    scrMessageSet(newsHeadline);
    scrMessageInsertBreaks(newsWidth);
    substate = 3;
}

if (substate == 3)
{
    if (fire2pressed)
    {
        scrMessageSet(newsBody);
        scrMessageInsertBreaks(newsWidth);
        textMessagePos = textMessageLength;
        substate = 6;
        fire2pressed = false;
    }
    else if (textMessagePos >= textMessageLength)
    {
        substate = 4;
    }
}

if (substate == 4)
{
    scrMessageSet(newsBody);
    scrMessageInsertBreaks(newsWidth);
    substate = 5;
}

if (substate == 5)
{
    if (fire2pressed)
    {
        scrMessageSet(newsBody);
        scrMessageInsertBreaks(newsWidth);
        textMessagePos = textMessageLength;
        substate = 6;
        fire2pressed = false;
    }
    else if (textMessagePos >= textMessageLength)
    {
        substate = 6;
    }
}

if (substate == 6)
{
    mute(sfx_speak_loop00);
    
    with (o14_NewsAnchor)
    {
        image_speed = 0;
        image_index = 3;
    }
    
    if (fire2pressed)
        substate = 7;
}

if (substate == 7)
    substate = 8;

if (substate == 8)
{
    if (scrTransitionDone())
        scr14_ChangeState(STATE_GAME_RESULTS);
}
