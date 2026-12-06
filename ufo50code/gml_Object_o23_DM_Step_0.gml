if (t == -1)
    exit;

if (mode == DM_CAMERA_MANUAL)
    exit;

if (blinkMode)
    blink = ++blink % 5;

if (t > 0)
{
    t--;
}
else if (mode == DM_STAGE_INTRO)
{
    scr23_SetDM(DM_LETS_GO);
}
else if (mode == DM_PRESS_BUTTON)
{
    scr23_SetDM(DM_PRESS_BUTTON);
}
else
{
    t = -1;
    blink = 0;
    mode = DM_OFF;
}

if (ball)
{
    ball_speed = min(ball_speed + 0.1, 10);
    ball_y = min(ball_y + ball_speed, ball_settle);
    
    if (ball_y >= ball_settle)
        ball_speed *= -ball_bounce;
}
