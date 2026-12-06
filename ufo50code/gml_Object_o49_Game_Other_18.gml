scr49_ClearObjects();
stateTimer++;

if (fire2pressed)
{
    if (scene < 5)
        scrBGM(bgm49_cutscene);
    else
        scrBGM(bgm49_end);
    
    futureState = STATE_CUTSCENES;
}
