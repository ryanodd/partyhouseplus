if (scr07_CheckDrawOkay())
    exit;

if (faceLeft)
    image_xscale = -1;
else
    image_xscale = 1;

if (state == 5)
{
    var _count = rotateGhostCount;
    
    if ((moveCount > 40 && moveCount < (waitCountMax * 4) && (moveCount % 2) == 0) || (moveCount % 4) == 0)
    {
        if (moveCount > 20)
        {
            for (var i = 0; i < _count; i++)
            {
                var _x = o07_Player.x + lengthdir_x(rotateDistance, rotateAngle + ((i / _count) * 360));
                var _y = o07_Player.y + lengthdir_y(rotateDistance * 0.8, rotateAngle + ((i / _count) * 360));
                draw_sprite(sprite_index, image_index, _x, _y);
            }
        }
        else
        {
            draw_sprite(sprite_index, image_index, x, y);
        }
    }
    
    exit;
}
else if (state == 3 && moveCount < 60 && rotateGhostCount > 0)
{
    var _count = rotateGhostCount;
    
    if ((moveCount % 4) == 0)
        draw_sprite(sprite_index, image_index, x, y);
    
    if ((moveCount % 2) == 0)
    {
        for (var i = 0; i < _count; i++)
        {
            var _x = x + lengthdir_x(120 - (moveCount * 2), rotateAngle + ((i / _count) * 360));
            var _y = y + lengthdir_y(120 - (moveCount * 2), rotateAngle + ((i / _count) * 360));
            draw_sprite(sprite_index, image_index, _x, _y);
        }
    }
    
    exit;
}

if (blink > 0)
{
    if (!blinkToggle)
        draw_sprite(sprite_index, image_index, x, y);
}
else
{
    draw_sprite(sprite_index, image_index, x, y);
}
