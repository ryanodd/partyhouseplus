if (!verify(o43_Game))
    exit;

draw_self();

if (sprite_index == s43_CoachThrow && image_index < 9)
{
    if (objectToThrow == BEANBAG || objectToThrow == BEANBAG_FOR_TEAM1 || objectToThrow == BEANBAG_FOR_TEAM2)
    {
        draw_sprite(s43_Beanbag, 0, x + 23, y - 9);
    }
    else if (objectToThrow == GATORADE || objectToThrow == GATORADE_FOR_TEAM1 || objectToThrow == GATORADE_FOR_TEAM2 || objectToThrow == GATORADE_FOR_BOTH)
    {
        draw_sprite(s43_Gatorade, 0, x + 23, y - 9);
    }
    else if (objectToThrow == BALLOON_FOR_TEAM1 || objectToThrow == BALLOON_FOR_TEAM2 || objectToThrow == BALLOON_FOR_BOTH)
    {
        draw_sprite(s43_WaterBalloonSmaller, 0, x + 22, y - 8);
    }
    else if (objectToThrow == GEARS_FOR_TEAM1 || objectToThrow == GEARS_FOR_TEAM2)
    {
        if (o43_Game.shotClock >= (o43_Game.SHOT_CLOCK_MAX + 120))
            count = 1;
        else if (o43_Game.shotClock >= (o43_Game.SHOT_CLOCK_MAX + 60))
            count = 2;
        else
            count = 3;
        
        var count = clamp(count, 1, 3);
        scrSetFont(global.fontDefaultNoShadow);
        draw_set_color(c_black);
        draw_text(x + 20, y - 11, string(count));
        scrFontDefault();
    }
}
