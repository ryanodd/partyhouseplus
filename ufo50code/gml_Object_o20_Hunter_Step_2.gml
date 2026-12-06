depth = 500 - y;

with (o20_Game)
{
    if (state != STATE_INTRO && state != STATE_GAME_OVER && state != STATE_2P_OVER)
        other.image_index = poweredUp[other.controller];
}

if (controller == 1 && sprite_index == s20_Hunter)
    sprite_index = s20_Hunter2;
