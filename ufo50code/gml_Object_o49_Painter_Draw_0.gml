if (global.cheatID != 3)
{
    for (var i = 0; i < 384; i += 16)
    {
        for (var j = 0; j < 216; j += 16)
            draw_sprite(s49_Floor, 2, i, j);
    }
}

with (o49_Game)
{
    if (state == STATE_PLAY || state == STATE_MATCH_OVER || state == STATE_CUTSCENES || state == STATE_CHEAT_MATCH_OVER)
    {
        var xview = camera_get_view_x(view_get_camera(0));
        var yview = camera_get_view_y(view_get_camera(0));
        
        for (var i = 0; i < BOARD_WIDTH; i++)
        {
            var _x = xview + (TILE_DIM * i);
            
            for (var j = 0; j < BOARD_HEIGHT; j++)
            {
                var _y = yview + (TILE_DIM * j);
                var _tile = abs(board[i][j]);
                
                if (TILE_DIM == 24)
                {
                    if (_tile == BLUE)
                        draw_sprite(s49_Paint, BLUE, _x, _y);
                    else if (_tile == RED)
                        draw_sprite(s49_Paint, RED, _x, _y);
                }
                else if (_tile == BLUE)
                {
                    draw_sprite(s49_Paint_16, BLUE, _x, _y);
                }
                else if (_tile == RED)
                {
                    draw_sprite(s49_Paint_16, RED, _x, _y);
                }
            }
        }
    }
}

for (var k = 0; k <= 1; k++)
{
    var obj;
    
    if (k == 0)
        obj = o49___Bot;
    
    if (k == 1)
        obj = o49_Racer;
    
    with (obj)
    {
        if (moveTimer > 0 && (deltaX != 0 || deltaY != 0) && willPaint && !crashTimer)
        {
            var leftX, topY, rightX, bottomY;
            
            if (faceDirection == UP)
            {
                leftX = x - (TILE_DIM / 2);
                rightX = (x + (TILE_DIM / 2)) - 1;
                topY = (y + (TILE_DIM / 2)) - 1;
                bottomY = ((floor(topY / TILE_DIM) + 1) * TILE_DIM) - 1;
            }
            
            if (faceDirection == DOWN)
            {
                leftX = x - (TILE_DIM / 2);
                rightX = (x + (TILE_DIM / 2)) - 1;
                bottomY = y - (TILE_DIM / 2) - 1;
                topY = floor(bottomY / TILE_DIM) * TILE_DIM;
            }
            
            if (faceDirection == LEFT)
            {
                leftX = (x + (TILE_DIM / 2)) - 1;
                rightX = ((floor(leftX / TILE_DIM) + 1) * TILE_DIM) - 1;
                topY = y - (TILE_DIM / 2);
                bottomY = (y + (TILE_DIM / 2)) - 1;
            }
            
            if (faceDirection == RIGHT)
            {
                rightX = x - (TILE_DIM / 2) - 1;
                leftX = floor(rightX / TILE_DIM) * TILE_DIM;
                topY = y - (TILE_DIM / 2);
                bottomY = (y + (TILE_DIM / 2)) - 1;
            }
            
            if (myColor == 1)
                draw_set_color(global.palette[21]);
            
            if (myColor == 2)
                draw_set_color(global.palette[15]);
            
            draw_rectangle(leftX, topY, rightX, bottomY, 0);
            draw_set_color(c_black);
            
            for (var i = leftX; i <= rightX; i++)
            {
                for (var j = topY; j <= bottomY; j++)
                {
                    if (((i + j) / 2) == floor((i + j) / 2))
                        draw_point(i, j);
                }
            }
        }
    }
}
