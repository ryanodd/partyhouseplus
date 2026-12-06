function scr42_AIAttackLogic()
{
    if (!hurt && !opp.invincible)
    {
        if (scr42_CheckRect(weaponAltRect, opp) && scrRandom(100) <= weaponAltOdds[d] && weaponAvail && !inBlock)
        {
            scr42_PressButton(F1, 1);
            scr42_PressButton(UP, 1);
        }
        else if (scr42_CheckRect(meleeRect, opp) && scrRandom(100) <= meleeOdds[d] && meleeAvail && opp.blockTime < blockTimeThreshold[d] && !inBlock)
        {
            aiDirection = faceOpponent;
            faceDirection = faceOpponent;
            scr42_PressButton(F1, 1);
            scr42_PressButton(DOWN, 1);
            scr42_PressButton(UP, false);
        }
        else if (scr42_CheckRect(weaponRect, opp) && scrRandom(100) <= weaponOdds[d] && weaponAvail && !inBlock)
        {
            scr42_PressButton(F1, 1);
            scr42_PressButton(UP, false);
            scr42_PressButton(DOWN, false);
        }
        else if (object_index == o42_Detonator && scr42_CheckRect(weaponDownRect, opp) && scrRandom(100) <= weaponAltOdds[d] && weaponAvail && !onGround)
        {
            scr42_PressButton(F1, 1);
            scr42_PressButton(DOWN, 1);
        }
        else if (scrRandom(100) <= weaponRandOdds[d] && weaponAvail && !inBlock && !ringAvail)
        {
            if ((aiDirection == LEFT && x > 192) || (aiDirection == RIGHT && x < 192))
            {
                scr42_PressButton(F1, 1);
                scr42_PressButton(UP, false);
                scr42_PressButton(DOWN, false);
            }
        }
        else if (opp.meleeRecovery && scrRandom(100) <= recoveryExploitOdds[d])
        {
            if (scr42_CheckRect(meleeRect, opp) && meleeAvail)
            {
                aiDirection = faceOpponent;
                faceDirection = faceOpponent;
                scr42_PressButton(F1, 1);
                scr42_PressButton(DOWN, 1);
                scr42_PressButton(UP, false);
            }
            else if (scr42_CheckRect(weaponRect, opp) && weaponAvail)
            {
                scr42_PressButton(F1, 1);
                scr42_PressButton(DOWN, false);
                scr42_PressButton(UP, false);
            }
        }
    }
}
