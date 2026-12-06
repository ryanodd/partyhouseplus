if (subState == 0)
{
    var bonusLife;
    
    if (totalScore >= POINTS_FOR_FIRST_LIFE && prevScore < POINTS_FOR_FIRST_LIFE)
        bonusLife = true;
    else if (totalScore >= POINTS_FOR_SECOND_LIFE && prevScore < POINTS_FOR_SECOND_LIFE)
        bonusLife = true;
    else if (totalScore >= POINTS_FOR_THIRD_LIFE && prevScore < POINTS_FOR_THIRD_LIFE)
        bonusLife = true;
    else if (totalScore >= POINTS_FOR_FOURTH_LIFE && prevScore < POINTS_FOR_FOURTH_LIFE)
        bonusLife = true;
    else if (totalScore >= POINTS_FOR_FIFTH_LIFE && prevScore < POINTS_FOR_FIFTH_LIFE)
        bonusLife = true;
    else
        bonusLife = false;
    
    prevScore = totalScore;
    
    if (bonusLife)
    {
        numLives++;
        bonusLife = false;
        subState = 1;
        scrSfx(soundBonusLife, 90);
    }
    else
    {
        subState = 2;
    }
}

if (subState == 1)
{
    if (stateTimer++ >= 80)
        subState = 2;
}
else if (subState == 2)
{
    if (fire2pressed)
        futureState = STATE_GET_READY;
}
