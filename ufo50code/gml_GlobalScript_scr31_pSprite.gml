function scr31_pSprite(arg0)
{
    sFace = 1;
    sDir = 0;
    iBtm = 0;
    iTop = 0;
    tSBtm = 0;
    
    if (arg0 == 0)
    {
        sBtmIdle = s31_p1BtmIdle;
        sBtmRun[4] = s31_p1Run_270;
        sBtmRun[3] = s31_p1Run_315;
        sBtmRun[2] = s31_p1Run_0;
        sBtmRun[1] = s31_p1Run_45;
        sBtmRun[0] = s31_p1Run_90;
        sTopIdle = s31_p1TopIdle;
        sTopFire[4] = s31_p1TopFire_270;
        sTopFire[3] = s31_p1TopFire_315;
        sTopFire[2] = s31_p1TopFire_0;
        sTopFire[1] = s31_p1TopFire_45;
        sTopFire[0] = s31_p1TopFire_90;
        sRoll = s31_p1Roll;
        sDrop = s31_p1Drop;
        sShadow = s31_p1Shadow;
        sBubble = s31_p1Bubble;
        sKnock = s31_p1Knockback;
        sDefeat = s31_p1Defeat;
        sVictory = s31_p1Victory;
        sShot1 = s31_p1Shot;
        sShot2 = s31_p1ShotBig;
        sBomb = s31_p1Bomb;
        sShield = s31_p1Shield;
        sOptionA = s31_p1OptionSmall;
        sOptionB = s31_p1Option;
        sOptionShot = s31_o1Shot;
        sSpark = s31_FxSparkB1;
        sPuff = s31_FxPuff1;
    }
    else
    {
        sBtmIdle = s31_p2BtmIdle;
        sBtmRun[4] = s31_p2Run_270;
        sBtmRun[3] = s31_p2Run_315;
        sBtmRun[2] = s31_p2Run_0;
        sBtmRun[1] = s31_p2Run_45;
        sBtmRun[0] = s31_p2Run_90;
        sTopIdle = s31_p2TopIdle;
        sTopFire[4] = s31_p2TopFire_270;
        sTopFire[3] = s31_p2TopFire_315;
        sTopFire[2] = s31_p2TopFire_0;
        sTopFire[1] = s31_p2TopFire_45;
        sTopFire[0] = s31_p2TopFire_90;
        sRoll = s31_p2Roll;
        sDrop = s31_p2Drop;
        sShadow = s31_p2Shadow;
        sBubble = s31_p2Bubble;
        sKnock = s31_p2Knockback;
        sDefeat = s31_p2Defeat;
        sVictory = s31_p2Victory;
        sShot1 = s31_p2Shot;
        sShot2 = s31_p2ShotBig;
        sBomb = s31_p2Bomb;
        sShield = s31_p2Shield;
        sOptionA = s31_p2OptionSmall;
        sOptionB = s31_p2Option;
        sOptionShot = s31_o2Shot;
        sSpark = s31_FxSparkB2;
        sPuff = s31_FxPuff2;
    }
}
