function scr09_EndStage()
{
    scrBGM(bgm09_stingWin, false);
    
    with (o09__AcidPuddle)
        instance_destroy();
    
    with (o09__Game)
    {
        stageEnd = true;
        dispCount = victoryDispTimer;
        genCount = 0;
    }
}
