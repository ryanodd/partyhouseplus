if (screenTrig == 1)
{
    screenTrig = 2;
    phase = 1;
}

if (phase == 1)
{
    t++;
    
    if (t >= 360)
    {
        instance_destroy();
        exit;
    }
    
    if ((t % 60) == 0)
    {
        with (o03_Mas)
            scrSfx(soundCoinTimer, 65);
    }
    
    if (instance_place(x, y, o03_Ufo))
    {
        var _coinTot = instance_number(o03_CoinSmall);
        var _onScreenTot = 0;
        
        for (var i = 0; i < _coinTot; i++)
        {
            var _coinCheck = instance_find(o03_CoinSmall, i);
            
            if (_coinCheck.x > camera_get_view_x(view_get_camera(0)) && _coinCheck.x < (camera_get_view_x(view_get_camera(0)) + 384))
                _onScreenTot++;
        }
        
        var _scoreVal;
        
        if (_onScreenTot > 2)
            _scoreVal = 100;
        else if (_onScreenTot == 2)
            _scoreVal = 200;
        else
            _scoreVal = 500;
        
        scr03_Score(_scoreVal);
        instance_destroy();
    }
}
