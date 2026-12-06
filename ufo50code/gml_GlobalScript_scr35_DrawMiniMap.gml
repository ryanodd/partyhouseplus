function scr35_DrawMiniMap(arg0, arg1, arg2, arg3)
{
    var _drawX = arg0;
    var _drawY = arg1;
    var _visionSize = arg2;
    var _drawMobs = arg3;
    var mapX = pX - floor(_visionSize / 2);
    var mapY = pY - floor(_visionSize / 2);
    
    for (var j = 0; j < _visionSize; j++)
    {
        for (var i = 0; i < _visionSize; i++)
        {
            var _tx = _drawX + (i * 8);
            var _ty = _drawY + (j * 8);
            var ti = mapX + i;
            var tj = mapY + j;
            var dt = true;
            
            if (ti <= -1 || ti >= 32 || tj <= -1 || tj >= 32)
            {
                draw_sprite(s35_Map, 0, _tx, _ty);
                continue;
            }
            else if (memory[ti][tj] == "1")
            {
                draw_sprite(s35_Map, 0, _tx, _ty);
                continue;
            }
            
            if (ti == pX && tj == pY)
            {
                draw_sprite(s35_Map, 3 + ((pDir % 360) / 90), _tx, _ty);
                dt = false;
            }
            
            if (dt && _drawMobs)
            {
                with (o35__EnemyMap)
                {
                    if (mx == ti && my == tj)
                    {
                        draw_sprite(s35_Map, 29, _tx, _ty);
                        dt = false;
                    }
                }
            }
            
            if (dt)
            {
                with (o35_iSwitch)
                {
                    if (ox == ti && oy == tj)
                    {
                        draw_sprite(s35_Map, 23 + flipped, _tx, _ty);
                        dt = false;
                    }
                }
            }
            
            if (dt)
            {
                with (o35_DroppedItem)
                {
                    if (ox == ti && oy == tj && o35_Game.map[ti][tj] != "*")
                    {
                        draw_sprite(s35_Map, 25, _tx, _ty);
                        dt = false;
                    }
                }
            }
            
            if (dt)
            {
                with (o35_iChest)
                {
                    if (ox == ti && oy == tj)
                    {
                        if (!opened)
                            draw_sprite(s35_Map, 26, _tx, _ty);
                        else
                            draw_sprite(s35_Map, 36, _tx, _ty);
                        
                        dt = false;
                    }
                }
            }
            
            if (dt)
            {
                with (o35_iMimic)
                {
                    if (ox == ti && oy == tj)
                    {
                        if (!used)
                            draw_sprite(s35_Map, 26, _tx, _ty);
                        else
                            draw_sprite(s35_Map, 36, _tx, _ty);
                        
                        dt = false;
                    }
                }
            }
            
            if (dt)
            {
                with (o35_iCrone)
                {
                    if (ox == ti && oy == tj)
                    {
                        draw_sprite(s35_Map, 27, _tx, _ty);
                        dt = false;
                    }
                }
            }
            
            if (dt)
            {
                with (o35_iRedKnight)
                {
                    if (ox == ti && oy == tj)
                    {
                        draw_sprite(s35_Map, 28, _tx, _ty);
                        dt = false;
                    }
                }
            }
            
            if (dt)
            {
                switch (map[ti][tj])
                {
                    case "@":
                        draw_sprite(s35_Map, 33, _tx, _ty);
                        break;
                    
                    case "0":
                        draw_sprite(s35_Map, 1, _tx, _ty);
                        break;
                    
                    case "1":
                    case "%":
                    case ":":
                        draw_sprite(s35_Map, 2, _tx, _ty);
                        break;
                    
                    case "4":
                    case "7":
                        draw_sprite(s35_Map, 7, _tx, _ty);
                        break;
                    
                    case "8":
                        draw_sprite(s35_Map, 8, _tx, _ty);
                        break;
                    
                    case "*":
                        draw_sprite(s35_Map, 30, _tx, _ty);
                        break;
                    
                    case "T":
                        draw_sprite(s35_Map, 9, _tx, _ty);
                        break;
                    
                    case "t":
                        draw_sprite(s35_Map, 10, _tx, _ty);
                        break;
                    
                    case "(":
                        draw_sprite(s35_Map, 17, _tx, _ty);
                        break;
                    
                    case ")":
                        draw_sprite(s35_Map, 17, _tx, _ty);
                        break;
                    
                    case "+":
                        if (instance_exists(o35_iThrone))
                            draw_sprite(s35_Map, 12, _tx, _ty);
                        else
                            draw_sprite(s35_Map, 37, _tx, _ty);
                        
                        break;
                    
                    case "=":
                        if (instance_exists(o35_iThrone))
                            draw_sprite(s35_Map, 13, _tx, _ty);
                        else
                            draw_sprite(s35_Map, 37, _tx, _ty);
                        
                        break;
                    
                    case "?":
                        draw_sprite(s35_Map, 14, _tx, _ty);
                        break;
                    
                    case ">":
                        draw_sprite(s35_Map, 18, _tx, _ty);
                        break;
                    
                    case "5":
                        if (map[ti][tj - 1] == "5")
                            draw_sprite(s35_Map, 0, _tx, _ty);
                        else
                            draw_sprite(s35_Map, 16, _tx, _ty);
                        
                        break;
                    
                    case "6":
                        if (map[ti][tj - 1] == "6")
                            draw_sprite(s35_Map, 20, _tx, _ty);
                        else
                            draw_sprite(s35_Map, 19, _tx, _ty);
                        
                        break;
                    
                    case "9":
                        if (map[ti][tj - 1] == "9")
                            draw_sprite(s35_Map, 22, _tx, _ty);
                        else
                            draw_sprite(s35_Map, 21, _tx, _ty);
                        
                        break;
                    
                    case "^":
                        draw_sprite(s35_Map, 34, _tx, _ty);
                        break;
                    
                    case "_":
                        draw_sprite(s35_Map, 35, _tx, _ty);
                        break;
                    
                    default:
                        if (ord(map[ti][tj]) >= 65 && ord(map[ti][tj]) < 73)
                            draw_sprite(s35_Map, 11, _tx, _ty);
                        else if (ord(map[ti][tj]) >= 97 && ord(map[ti][tj]) < 105)
                            draw_sprite(s35_Map, 11, _tx, _ty);
                        else
                            draw_sprite(s35_Map, 1, _tx, _ty);
                        
                        break;
                }
            }
        }
    }
    
    if (warping)
    {
        var _iconFrame = 31 + scr35_TileCheckSolid(map[warptoX][warptoY]);
        
        if (warptoX == pX && warptoY == pY)
            _iconFrame = 38;
        
        if (warptoX >= mapX && warptoY >= mapY && warptoX < (mapX + _visionSize) && warptoY < (mapY + _visionSize))
            draw_sprite(s35_Map, _iconFrame, _drawX + ((warptoX - mapX) * 8), _drawY + ((warptoY - mapY) * 8));
    }
}
