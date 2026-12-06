if (o15_Game.state == -2)
    exit;

if (instance_exists(o15_HighJumpBlast))
{
    if (highJumpAnimToggle)
        draw_sprite(s15_HighJumpBlast, 0, x, y - 12);
    else
        draw_sprite(s15_HighJumpBlast, 1, x, y - 12);
}

var fDraw;

if (faceLeft)
    fDraw = -1;
else
    fDraw = 1;

if (doubleJump > 0)
    sprTorso = s15_Player1Torso;
else
    sprTorso = s15_Player2Torso;

if (holdUp)
{
    if (doubleJump > 0)
        sprTorso = s15_Player1TorsoU;
    else
        sprTorso = s15_Player2TorsoU;
}
else if (holdDown)
{
    if (doubleJump > 0)
        sprTorso = s15_Player1TorsoD;
    else
        sprTorso = s15_Player2TorsoD;
}

if (stunned)
{
    sprite_index = s15_Player2Stunned;
    
    if (blinkToggle)
    {
        draw_sprite_ext(sprite_index, image_index, x, y, fDraw, image_yscale, image_angle, c_white, 1);
    }
    else
    {
    }
}
else
{
    draw_sprite_ext(sprite_index, image_index, x, y, fDraw, image_yscale, image_angle, c_white, 1);
    
    if (!dead && (doubleJump > 0 || doubleShot))
        draw_sprite_ext(sprTorso, image_index, x, y, fDraw, image_yscale, image_angle, c_white, image_alpha);
}

if (debugOn)
    draw_text(camera_get_view_x(view_get_camera(0)) + 8, camera_get_view_y(view_get_camera(0)) + 16, "GOD");
