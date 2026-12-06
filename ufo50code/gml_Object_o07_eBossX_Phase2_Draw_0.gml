if (scr07_CheckDrawOkay())
    exit;

if (state == -99 && (150 - scrIRandom(100)) > moveCount)
{
    if ((100 - scrIRandom(100)) > moveCount)
        draw_sprite_ext(s07_eBossXFinal_Body, 0, x - (32 * image_xscale), y - (24 * image_yscale), image_xscale, image_yscale, 0, c_white, 1);
    
    draw_sprite_ext(s07_eBossXFinal_Head, 0, x - lerp(6 * image_xscale, 0, clamp(1 - (moveCount / 100), 0, 1)), y + lerp(6 * image_yscale, -16 * image_yscale, clamp(1 - (moveCount / 100), 0, 1)), image_xscale, image_yscale, 0, c_white, 1);
    exit;
}

if (faceLeft)
    image_xscale = -1;
else
    image_xscale = 1;

if (flip)
    image_yscale = -1;
else
    image_yscale = 1;

var _drawArms = 0;

if (sprite_index == s07_eBossXUnitRed_Walk)
    _drawArms = 1;

if (sprite_index == s07_eBossXUnitRed_Crouch)
    _drawArms = 2;

if (blink > 0 && !blinkToggle)
{
    if (blinkToggle)
        draw_self();
}
else
{
    if (_drawArms == 1)
        draw_sprite_ext(s07_eBossX_Tentacle, (moveCount + 4) div 8, x + (6 * image_xscale), y - (3 * image_yscale), -1, image_yscale, 0, c_white, 1);
    
    if (_drawArms == 2)
        draw_sprite_ext(s07_eBossX_Tentacle, (moveCount + 5) div 10, x + (8 * image_xscale), y + (9 * image_yscale), 1, image_yscale, 0, c_white, 1);
    
    draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, 0, c_white, 1);
    
    if (_drawArms == 1)
        draw_sprite_ext(s07_eBossX_Tentacle, moveCount div 8, x - (10 * image_xscale) - ((image_index % 4) * image_xscale * 0.5), y - (3 * image_yscale), 1, image_yscale, 0, c_white, 1);
    
    if (_drawArms == 2)
        draw_sprite_ext(s07_eBossX_Tentacle, moveCount div 10, x - (8 * image_xscale), y + (9 * image_yscale), 1, image_yscale, 0, c_white, 1);
}
