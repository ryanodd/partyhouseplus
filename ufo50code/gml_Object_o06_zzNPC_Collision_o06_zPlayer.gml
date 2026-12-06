var _npc = id;
var _player = other.id;

if (!global.textboxExists && _player.z <= 16 && collideCount == 0)
{
    _npc.collideCount = 30;
    _player.ballDir = point_direction(_npc.x, _npc.y, _player.x, _player.y);
    _player.ballSpeed = 0.5;
    _player.zVel = 2;
    
    if (_npc.npc_id == "wise_ball")
        sprite_index = s06_NPCBallWise;
    else if (_npc.canBeRescued)
        sprite_index = s06_NPCBallTalk2;
    else
        sprite_index = s06_NPCBallTalk1;
    
    image_speed = 0.01;
    
    if (array_length(_npc.str) > 6)
        scrDrawTextBoxEx(global.g06_tx, global.g06_ty, global.g06_tw, global.g06_th, -1000, str[0], str[1], str[2], str[3], str[4], str[5], str[6], str[7], str[8]);
    else if (array_length(_npc.str) > 3)
        scrDrawTextBoxEx(global.g06_tx, global.g06_ty, global.g06_tw, global.g06_th, -1000, str[0], str[1], str[2], str[3], str[4], str[5]);
    else
        scrDrawTextBoxEx(global.g06_tx, global.g06_ty, global.g06_tw, global.g06_th, -1000, str[0], str[1], str[2]);
    
    if (instance_exists(o06__Game))
        o06__Game.portraitFrame = _npc.portraitFrame;
    
    if (_npc.canBeRescued)
    {
        scrSfx(sfx_special12, 60);
        _npc.isRescued = true;
        
        for (var i = 0; i < 15; i++)
        {
            if (o06__Game.npcRescue[i] == "")
            {
                o06__Game.npcRescue[i] = _npc.npc_id;
                break;
            }
        }
        
        scrSaveGame(0);
    }
    else
    {
        scrSfx(sfx_score01, 60);
    }
}

if (collideCount > 0)
    collideCount = 30;
