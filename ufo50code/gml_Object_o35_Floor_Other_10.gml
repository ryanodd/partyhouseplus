var _facing_dir = o35_Game.pDir;
var _s = "";

for (var _dist = 0; _dist < 4; _dist++)
{
    for (var _side = -1; _side <= 1; _side++)
    {
        var _xcheck = o35_Game.pX + lengthdir_x(_dist, _facing_dir) + (lengthdir_x(1, _facing_dir - (90 * _side)) * abs(_side));
        var _ycheck = o35_Game.pY + lengthdir_y(_dist, _facing_dir) + (lengthdir_y(1, _facing_dir - (90 * _side)) * abs(_side));
        var _current = o35_Game.map[clamp(_xcheck, 0, o35_Game.mapSize - 1)][clamp(_ycheck, 0, o35_Game.mapSize - 1)];
        
        switch (_current)
        {
            case "6":
                spriteAt[_dist][_side + 1] = s35_FloorPoison;
                break;
            
            case "9":
                spriteAt[_dist][_side + 1] = s35_FloorLava;
                break;
            
            case "5":
                if (o35_Game.currentEnviron == 1)
                    spriteAt[_dist][_side + 1] = s35_FloorHole_Slime;
                else if (o35_Game.currentEnviron == 2)
                    spriteAt[_dist][_side + 1] = s35_FloorHole_Deep;
                else
                    spriteAt[_dist][_side + 1] = s35_FloorHole_Dungeon;
                
                break;
            
            case ">":
                spriteAt[_dist][_side + 1] = s35_StairsDown_Dungeon;
                break;
            
            case "^":
                spriteAt[_dist][_side + 1] = s35_FloorSpikes;
                break;
            
            case "_":
                spriteAt[_dist][_side + 1] = s35_FloorSpikesRetracted;
                break;
            
            default:
                spriteAt[_dist][_side + 1] = -1;
                break;
        }
        
        switch (_current)
        {
            case "5":
            case "6":
            case "9":
            case ">":
            case "^":
            case "_":
                if (_side == 0)
                {
                    if (o35_Game.map[_xcheck + lengthdir_x(1, _facing_dir)][_ycheck + lengthdir_y(1, _facing_dir)] == _current)
                        frameAt[_dist][_side + 1] = _dist;
                    else
                        frameAt[_dist][_side + 1] = _dist + 4;
                }
                else
                {
                    frameAt[_dist][_side + 1] = _dist + 8;
                }
                
                break;
            
            default:
                frameAt[_dist][_side + 1] = -1;
                break;
        }
        
        _s += o35_Game.map[clamp(_xcheck, 0, o35_Game.mapSize - 1)][clamp(_ycheck, 0, o35_Game.mapSize - 1)];
    }
}
