with (o02_Game)
{
    if (state == STATE_PLAY || state == STATE_MATCH_OVER || state == STATE_CREDITS)
        other.visible = true;
    else
        other.visible = false;
}
