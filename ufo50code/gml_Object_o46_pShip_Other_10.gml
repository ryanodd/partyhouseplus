if (!instance_exists(o46_Mas))
    exit;

with (o46_Mas)
    scrSfx(soundPlayerDie, 80);

scr46_FxPuff(x, y, 1);
scrFFrame(8);
global.g46_nohit = false;
o46_Mas.shipLife[num]--;

if (o46_Mas.shipLife[num] > 0)
{
    sprite_index = sDamaged[num];
    damaged = 1;
}
else
{
    with (o46_Mas)
    {
        shipDead[other.num] = true;
        var _gameover = false;
        
        if (global.numPlayers == 1)
            _gameover = true;
        else if (shipDead[0] && shipDead[1])
            _gameover = true;
        else
            camLerp = camLerpMax;
        
        if (_gameover)
        {
            muteBGM();
            camMode = 0;
            depth = -50;
        }
    }
    
    instance_destroy();
}
