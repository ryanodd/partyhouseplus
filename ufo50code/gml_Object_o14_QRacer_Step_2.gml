depth = (camera_get_view_y(view_get_camera(0)) + 216) - y;

if (!cripple)
    image_speed = speed / 5;
else
    image_speed = speed / 2;

if (drugs)
    sprite_index = s14_qRunDrug;
else if (body == o14_Game.BODY_BLUE)
    sprite_index = s14_qRunBlueBody;
else if (body == o14_Game.BODY_YELLOW)
    sprite_index = s14_qRunYellowBody;
else if (body == o14_Game.BODY_WHITE)
    sprite_index = s14_qRunWhiteBody;
else
    sprite_index = s14_qRun;
