if (other.player == -4 && o26_vsScoreP1.myScore < o26__Game.vsScoreMax && o26_vsScoreP2.myScore < o26__Game.vsScoreMax)
{
    with (o26__Game)
        scrSfx(soundItemCollect, 80);
    
    event_user(0);
    
    with (o26_vsScoreP1)
        myScore++;
}
