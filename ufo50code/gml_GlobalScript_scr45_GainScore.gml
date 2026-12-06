function scr45_GainScore()
{
    with (o45__Game)
    {
        var _stage = argument[0];
        
        if (room == rm45_CyberOwls2)
            _stage = 4;
        
        var _prevScoreStage = score_45[_stage];
        var _prevScoreTotal = scr45_GetScoreTotal();
        score_45[_stage] += argument[1];
        var _gainLife = false;
        
        if ((score_45[_stage] % 750) < (_prevScoreStage % 750))
            _gainLife = true;
        
        if ((scr45_GetScoreTotal() % 1500) < (_prevScoreTotal % 1500))
            _gainLife = true;
        
        if (_gainLife)
        {
            with (o45__Game)
                scrSfx(soundExtend, 70);
            
            recoveriesExtra++;
            var _fx;
            
            with (o45__pAsimov)
                _fx = instance_create(x, y - 16, o45_Alert);
            
            with (o45__pEngle)
                _fx = instance_create(x, y - 16, o45_Alert);
            
            with (o45__pTop)
                _fx = instance_create(x, y - 16, o45_Alert);
            
            with (o45__pHux)
                _fx = instance_create(x, y - 16, o45_Alert);
            
            with (_fx)
            {
                sprite_index = s45_OwlMedal;
                image_index = 1;
                img = 1;
            }
        }
        
        if (argument_count > 2)
            scrTextPopup(argument[2], argument[3], string(argument[1]), 60);
    }
}
