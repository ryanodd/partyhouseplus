if (!instance_exists(o29_Game))
    exit;

if (o29_Game.state == o29_Game.STATE_LEVEL_GEN)
    exit;

var body = instance_place(x, y - 2, o29_PlayerDead);
var body2 = instance_place(x, y - 2, o29_PlayerDeadNoPlat);
var block = instance_place(x, y - 2, o29_PlayerTurnToStone);
var wall = instance_place(x, y - 2, oJPlat___Wall);
var enemy1 = instance_place(x, y - 2, o29_EnemyPatroller);
var enemy3 = instance_place(x, y - 2, o29_EnemyRammer);
var enemy6 = instance_place(x, y - 2, o29_EnemyRoller);
var player = instance_place(x, y - 2, o29_Player);

if (instance_exists(player) && player.deltaY < 0)
    player = -4;

previousSetting = switchOn;

if (instance_exists(body) || instance_exists(body2) || instance_exists(block) || instance_exists(wall) || instance_exists(player) || instance_exists(enemy1) || instance_exists(enemy3) || instance_exists(enemy6))
    switchOn = true;
else
    switchOn = false;

if (switchOn != previousSetting)
{
    var onScreenBlocksAffected = 0;
    
    with (o29_BlockGateClosed)
    {
        if (type == other.type)
        {
            open = true;
            
            if (scrOnScreenEx(0))
                onScreenBlocksAffected++;
        }
    }
    
    with (o29_BlockGateOpen)
    {
        if (type == other.type)
        {
            close = true;
            
            if (scrOnScreenEx(0))
                onScreenBlocksAffected++;
        }
    }
    
    if (onScreenBlocksAffected > 0)
    {
        if (switchOn)
        {
            if (instance_exists(o29_Player))
            {
                with (o29_Game)
                    scrSfx(soundSwitchOn, 50, false, false);
            }
        }
        else
        {
            with (o29_Game)
            {
                mute(soundSwitchOn);
                scrSfx(soundSwitchOff, 40);
            }
        }
    }
}
