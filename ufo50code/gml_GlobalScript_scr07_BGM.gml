function scr07_BGM(arg0)
{
    var TYPE_ZONE = 0;
    var TYPE_BOSS = 1;
    var TYPE_BOSS_FINAL = 2;
    var TYPE_TERMINAL = 3;
    var _type = arg0;
    
    with (o07__Game)
    {
        if (_type == TYPE_ZONE)
        {
            switch (room)
            {
                case rm07_GravGuns:
                    scrBGM(bgm07_stage01);
                    break;
                
                case rm07_GravGuns2:
                    scrBGM(bgm07_stage02);
                    break;
                
                case rm07_GravGuns3:
                    scrBGM(bgm07_stage03);
                    break;
                
                case rm07_GravGuns4:
                    scrBGM(bgm07_stage04);
                    break;
            }
            
            exit;
        }
        
        if (_type == TYPE_BOSS)
        {
            scrBGM(bgm07_boss);
            mute(soundBossWarning);
            exit;
        }
        
        if (_type == TYPE_BOSS_FINAL)
        {
            scrBGM(bgm07_boss);
            mute(soundBossWarning);
            exit;
        }
        
        if (_type == TYPE_TERMINAL)
        {
            scrBGM(bgm07_terminal);
            exit;
        }
    }
}
