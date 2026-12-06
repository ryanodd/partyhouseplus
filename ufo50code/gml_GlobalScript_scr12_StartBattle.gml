function scr12_StartBattle()
{
    with (o12__Game)
    {
        playBattleBGM = true;
        
        if (battleType == 0 || battleType >= 100)
        {
            if (area == AREA_SPIRITREALM || area == AREA_MESCALITO)
                playBattleBGM = false;
        }
        
        if (playBattleBGM)
        {
            scr12_MuteBGM();
            bgmTrig = false;
        }
        
        scrSfx(soundBattleStart, 80);
        var _p = party[0];
        
        if (instance_exists(_p))
            instance_create(_p.x, _p.y, o12_BattleStartIcon);
        
        fire1pressedBuffered = false;
        state = GAMESTATE_BATTLE_ALERT;
    }
}
