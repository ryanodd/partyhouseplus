var _player = other.id;

if (_player.state != _player.STATE_STUNNED && _player.faceDir != faceDir)
{
    with (_player)
    {
        scr22_SwitchState(STATE_STUNNED);
        stunCount = round(48 * global.g22_speedR);
        z = 1;
        xVel = 1 * faceDir;
        zVel = 3;
        chargeCount = 0;
        scr22_AmmoChange(-1);
    }
    
    if (global.g22_enforceRules)
    {
        with (o22_Game)
        {
            if (penaltyTimer == -1)
            {
                stallTime = 0;
                penaltyTimer = 16;
                penaltySide = !_player.team;
            }
        }
    }
}
