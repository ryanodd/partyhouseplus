if (o10_Game.spawnBosses)
    exit;

if (faceLeft)
    image_xscale = -1;
else
    image_xscale = 1;

if (state == 4)
{
    draw_sprite(s10_AlienTeleport, warpTime % 2, x + (sign((warpTime % 2) - 0.5) * lengthdir_y(48, 180 * (warpTime / 96))), y);
    exit;
}

if (blink > 0)
{
    if (blinkToggle)
    {
    }
    else
    {
        draw_self();
    }
}
else
{
    draw_self();
}

if (state == 6 && (moveCount > 10 || (moveCount % 2) == 0))
{
    if (laserDir == 0)
    {
        if (moveCount > 30)
        {
            draw_set_color(global.palette[4]);
            
            if ((moveCount % 2) == 0)
            {
                draw_line_width(0, targetY, room_width, targetY, 3);
            }
            else
            {
                draw_set_color(global.palette[0]);
                draw_line(0, targetY - 15, room_width, targetY - 15);
                draw_line(0, targetY + 15, room_width, targetY + 15);
            }
        }
        else
        {
            draw_set_color(global.palette[4]);
            draw_line_width(0, targetY, room_width, targetY, moveCount + 8);
            draw_set_color(global.palette[0]);
            draw_line_width(0, targetY, room_width, targetY, moveCount);
        }
    }
    else if (laserDir == 1)
    {
        if (moveCount > 30)
        {
            draw_set_color(global.palette[4]);
            
            if ((moveCount % 2) == 0)
            {
                draw_line_width(targetX, 0, targetX, room_height, 3);
            }
            else
            {
                draw_set_color(global.palette[0]);
                draw_line(targetX - 15, 0, targetX - 15, room_height);
                draw_line(targetX + 15, 0, targetX + 15, room_height);
            }
        }
        else
        {
            draw_set_color(global.palette[4]);
            draw_line_width(targetX, 0, targetX, room_height, moveCount + 8);
            draw_set_color(global.palette[0]);
            draw_line_width(targetX, 0, targetX, room_height, moveCount);
        }
    }
}

draw_set_color(global.palette[0]);
