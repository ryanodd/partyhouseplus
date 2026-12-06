function scr42_AIBlockLogic()
{
    if (scr42_CheckRect(blockRect, opp) && scrRandom(100) <= blockEarlyOdds[d] && !opp.hurt && !opp.coolDownTimer && !opp.meleeRecovery && !inBlock)
    {
        scr42_PressButton(DOWN, earlyBlockTime[d]);
        scr42_PressButton(F1, false);
        aiDirection = faceOpponent;
    }
    else if (scr42_CheckRect(blockRect, opp) && scrRandom(100) <= blockSmartOdds[d] && opp.meleeTime >= meleeTimeThreshold[d] && (opp.inMelee || opp.specialMelee) && !opp.hurt && !opp.coolDownTimer && !opp.meleeRecovery && !inBlock)
    {
        scr42_PressButton(DOWN, 16);
        scr42_PressButton(F1, false);
        aiDirection = faceOpponent;
    }
}
