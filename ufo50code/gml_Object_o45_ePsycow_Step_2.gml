if (hp < 1 && state != -99)
{
    if (worth > 0)
        scr45_GainScore(1, worth * o45__pEngle.combo, x, y - 16);
    
    state = -99;
}
