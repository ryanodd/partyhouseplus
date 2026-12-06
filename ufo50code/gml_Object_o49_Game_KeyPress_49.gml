exit;

if (state != STATE_GAME_COMPLETE)
{
    muteBGM();
    level++;
    futureState = STATE_LEVEL_GEN;
}
