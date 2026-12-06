function scr42_AIClearMines()
{
    if (scrRandom(100) <= mineClearOdds[1] && scr42_CheckRect(mineRect, o42_LandMine) && onGround && meleeAvail && !invincible)
    {
        scr42_PressButton(F1, 1);
        scr42_PressButton(DOWN, 1);
    }
}
