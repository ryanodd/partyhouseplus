if (!verify(o39__Game))
    exit;

if (sprite_index == s39_IntroRoad && crash)
{
    scrSfx(o39__Game.soundIntroSwell, 30);
    sprite_index = s39_IntroCrash;
}
else if (sprite_index == s39_IntroCrash)
{
    scrExitToTitleScreen();
}
else if (sprite_index == s39_IntroRoad && scare)
{
    if (o39__Game.endingType == 1)
    {
        if (o39__Game.killerAlt == 1)
            sprite_index = s39_IntroEndAlt;
        else
            sprite_index = s39_IntroEnd;
    }
    else if (o39__Game.endingType == 3)
    {
        sprite_index = s39_IntroEndSmile;
    }
}
else if (sprite_index == s39_IntroEndInfected && scare)
{
    sprite_index = s39_IntroEndInfected2;
}
else if (sprite_index == s39_IntroEndHamfected && scare)
{
    sprite_index = s39_IntroEndHamfected2;
}
else if (sprite_index == s39_IntroEnd)
{
    muteBGM();
    scrSfx(o39__Game.soundRevealHorror, 30);
    sprite_index = s39_IntroEndFreeze;
}
else if (sprite_index == s39_IntroEndAlt)
{
    muteBGM();
    scrSfx(o39__Game.soundRevealHorror, 30);
    sprite_index = s39_IntroEndAltFreeze;
}
else if (sprite_index == s39_IntroEndInfected2)
{
    muteBGM();
    scrSfx(o39__Game.soundRevealHorror, 30);
    sprite_index = s39_IntroEndInfectedFreeze;
}
else if (sprite_index == s39_IntroEndHamfected2)
{
    muteBGM();
    scrSfx(o39__Game.soundRevealHorror, 30);
    sprite_index = s39_IntroEndHamfectedFreeze;
}
else if (sprite_index == s39_IntroEndSmile)
{
    scrBGM(bgm39_stingWin, false);
    sprite_index = s39_IntroEndSmileFreeze;
}
