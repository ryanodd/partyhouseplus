function scr47PlayerScore(arg0)
{
    var _scoreAdd = arg0;
    
    if (_scoreAdd == 0)
        exit;
    
    with (oPlayer)
    {
        pscore += _scoreAdd;
        levelscore += _scoreAdd;
    }
}
