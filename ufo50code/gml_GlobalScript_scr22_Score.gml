function scr22_Score(arg0)
{
    with (o22_Game)
    {
        if (state == STATE_PLAY_BALL)
        {
            scr22_SwitchSub(SUB_SCORE);
            lastScored = !arg0;
        }
    }
}
