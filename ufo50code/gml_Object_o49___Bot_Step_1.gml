if (!verify(o49_Game))
    exit;

if (moveTimer == 0 && willPaint)
{
    if (is_array(o49_Game.board))
    {
        if (prevX >= 0 && prevY >= 0)
        {
            var xx = floor((prevX - camera_get_view_x(view_get_camera(0))) / TILE_DIM);
            var yy = floor((prevY - camera_get_view_y(view_get_camera(0))) / TILE_DIM);
            
            if (xx >= 0 && xx < o49_Game.BOARD_WIDTH && yy >= 0 && yy < o49_Game.BOARD_HEIGHT)
            {
                if (o49_Game.board[xx][yy] >= 0 && o49_Game.board[xx][yy] != myColor)
                {
                    o49_Game.board[xx][yy] = myColor;
                    
                    if (claimsPowerUps)
                    {
                        var powerUp = instance_position(prevX, prevY, o49_PowerUps);
                        
                        with (o49_Racer)
                        {
                            if (myColor == other.myColor)
                                scr49_ClaimPowerUp(powerUp);
                        }
                    }
                }
            }
        }
    }
}
