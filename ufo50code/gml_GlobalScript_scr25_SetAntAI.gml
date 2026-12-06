function scr25_SetAntAI(arg0, arg1)
{
    state = ANTSTATE_ACTIVE;
    aiPrev = ai;
    ai = arg0;
    moveCount = arg1;
}
