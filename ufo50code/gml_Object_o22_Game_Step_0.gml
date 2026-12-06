scrGetInputMerged();

if (state == STATE_CHAR_SELECT)
    event_user(0);
else if (state == STATE_MATCH_PREP)
    event_user(1);
else if (state == STATE_MATCH_INTRO)
    event_user(2);
else if (state == STATE_PLAY_BALL)
    event_user(3);
else if (state == STATE_MATCH_OVER)
    event_user(4);
else if (state == STATE_GAME_OVER)
    event_user(5);
else if (state == STATE_VICTORY)
    event_user(6);
else if (state == STATE_OPTIONS)
    event_user(15);
