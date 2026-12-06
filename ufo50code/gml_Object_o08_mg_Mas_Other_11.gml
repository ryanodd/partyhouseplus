miscCount = 120;
state = MGSTATE_GAME_OVER;
highscore = false;
currScore *= scoreMult;

if (currScore > scores[gamesOrdered[game]])
{
    scores[gamesOrdered[game]] = currScore;
    highscore = true;
    
    for (var i = 0; i < 50; i++)
        totalScore += scores[i];
    
    if (totalScore > 999999)
        totalScore = 999999;
}
