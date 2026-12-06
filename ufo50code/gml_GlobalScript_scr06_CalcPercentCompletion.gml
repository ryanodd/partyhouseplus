function scr06_CalcPercentCompletion()
{
    if (!instance_exists(o06__Game))
        return 0;
    
    var _maxClubs = 20;
    var _maxNPCs = 8;
    var _maxParbots = 10;
    var _maxUpgrades = 4;
    var _maxTees = 4;
    var _numClubs = 0;
    var _numParbots = 0;
    var _numNPCs = 0;
    var _numTees = 0;
    
    for (var i = 0; i < 20; i++)
    {
        if (o06__Game.clubs[i])
            _numClubs++;
        
        if (o06__Game.parbot[i])
            _numParbots++;
        
        if (o06__Game.npcRescue[i] != "")
            _numNPCs++;
    }
    
    var _numUpgrades = o06__Game.golfSandRoll + o06__Game.golfWaterRoll + o06__Game.golfBuster + o06__Game.golfBrake;
    
    for (var i = 0; i < 4; i++)
    {
        if (o06__Game.teesFound[i])
            _numTees++;
    }
    
    var _clubPercent = round(20 * (_numClubs / _maxClubs));
    var _npcPercent = round(20 * (_numNPCs / _maxNPCs));
    var _parbotPercent = round(20 * (_numParbots / _maxParbots));
    var _upgradePercent = round(20 * (_numUpgrades / _maxUpgrades));
    var _teesPercent = round(20 * (_numTees / _maxTees));
    var _totalPercent = _clubPercent + _npcPercent + _parbotPercent + _upgradePercent + _teesPercent;
    return _totalPercent;
}
