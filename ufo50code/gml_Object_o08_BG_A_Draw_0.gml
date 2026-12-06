if (state == 11)
    exit;

var bgy = floor((48 + yOff) / 8) * 8;

if (global.gv08_stage == 0)
{
    draw_sprite(bg08_UFO_VR1, 0, 0, bgy);
    
    for (var i = 0; i < 3; i++)
        draw_sprite(s08_BGpart01, 0, dx[0][i], bgy + dy[0][i]);
}
else if (global.gv08_stage == 1)
{
    draw_sprite_part(bg08_UFO_VR2, 0, 0, 0, 384, 64, dx[1][0], bgy);
    draw_sprite_part(bg08_UFO_VR2, 0, 0, 64, 384, 64, dx[1][1], bgy + 64);
    draw_sprite_part(bg08_UFO_VR2, 0, 0, 128, 384, 40, dx[1][2], bgy + 128);
}

if (global.gv08_stage == 2)
{
    draw_sprite(bg08_UFO_VR3, 0, 0, bgy);
    
    for (var i = 0; i < 9; i++)
        draw_sprite(s08_BGpart02, di[2][i], dx[2][i], bgy + dy[2][i]);
}
else if (global.gv08_stage == 3)
{
    draw_sprite_part(bg08_UFO_VR4, 0, 0, 0, 384, 64, dx[3][0], bgy);
    draw_sprite_part(bg08_UFO_VR4, 0, 0, 64, 384, 64, dx[3][1], bgy + 64);
    draw_sprite_part(bg08_UFO_VR4, 0, 0, 128, 384, 40, dx[3][2], bgy + 128);
}

if (global.gv08_stage == 4)
{
    draw_sprite(bg08_UFO_VR5, 0, 0, bgy);
    
    if (!fireWall)
    {
        for (var i = 0; i < 7; i++)
            draw_sprite(s08_BGpart03, di[4][i], dx[4][i], bgy + dy[4][i]);
    }
    else
    {
        for (var i = 0; i < 3; i++)
        {
            var ii = floor(tAnim / 16);
            draw_sprite(s08_BGfire, ii, 0, 48 + (64 * i));
            draw_sprite_ext(s08_BGfire, ii, 384, 48 + (64 * i), -1, 1, 0, c_white, 1);
        }
    }
}
