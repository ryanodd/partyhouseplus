function scr50_PredictBattle(arg0, arg1, arg2, arg3, arg4)
{
    var _myUnits = arg0;
    var _oppUnits = arg1;
    var _currTerrain = arg2;
    var _surpriseAttack = arg3;
    var _myTeam = arg4;
    
    if (_myTeam == 1)
        _oppTeam = 2;
    else
        _oppTeam = 1;
    
    myTotalUnitValue = 0;
    oppTotalUnitValue = 0;
    myTotalRangeValue = 0;
    oppTotalRangeValue = 0;
    myRPSValue = 0;
    oppRPSValue = 0;
    myCombatValue = 0;
    oppCombatValue = 0;
    myUnitValues = false;
    oppUnitValues = false;
    
    for (var i = 0; i < NUM_UNITS; i++)
    {
        myUnitValues[i] = 0;
        oppUnitValues[i] = 0;
    }
    
    for (var i = 0; i < NUM_UNITS; i++)
    {
        repeat (_myUnits[i])
        {
            myTotalUnitValue += UNIT_VALUE[i];
            myUnitValues[i] += UNIT_VALUE[i];
            
            if (i == ARCHERS || i == PRIESTS)
                myTotalRangeValue += UNIT_VALUE[i];
        }
        
        repeat (_oppUnits[i])
        {
            oppTotalUnitValue += UNIT_VALUE[i];
            oppUnitValues[i] += UNIT_VALUE[i];
            
            if (i == ARCHERS || i == PRIESTS)
                oppTotalRangeValue += UNIT_VALUE[i];
        }
    }
    
    myRPSValue += min(myUnitValues[SOLDIERS], oppUnitValues[KNIGHTS]);
    myRPSValue += min(myUnitValues[KNIGHTS], oppUnitValues[ARCHERS]);
    myRPSValue += min(myUnitValues[ARCHERS], oppUnitValues[PRIESTS]);
    myRPSValue += min(myUnitValues[PRIESTS], oppUnitValues[BOMBERS]);
    myRPSValue += min(myUnitValues[BOMBERS], oppUnitValues[SOLDIERS]);
    oppRPSValue += min(oppUnitValues[SOLDIERS], myUnitValues[KNIGHTS]);
    oppRPSValue += min(oppUnitValues[KNIGHTS], myUnitValues[ARCHERS]);
    oppRPSValue += min(oppUnitValues[ARCHERS], myUnitValues[PRIESTS]);
    oppRPSValue += min(oppUnitValues[PRIESTS], myUnitValues[BOMBERS]);
    oppRPSValue += min(oppUnitValues[BOMBERS], myUnitValues[SOLDIERS]);
    myCombatValue = myTotalUnitValue + myRPSValue;
    oppCombatValue = oppTotalUnitValue + oppRPSValue;
    
    if (!_surpriseAttack)
    {
        if (_currTerrain == _myTeam)
            myCombatValue += myTotalRangeValue;
        
        if (_currTerrain == CHASM)
            myCombatValue += myTotalRangeValue;
        
        if (_currTerrain == _oppTeam)
            oppCombatValue += oppTotalRangeValue;
        
        if (_currTerrain == CHASM)
            oppCombatValue += oppTotalRangeValue;
    }
    
    if ((_myUnits[ARCHERS] + _myUnits[PRIESTS] + _myUnits[BOMBERS]) == 0 && _oppUnits[BOMBERS] > 0)
        myCombatValue = -40;
    
    if ((_oppUnits[ARCHERS] + _oppUnits[PRIESTS] + _oppUnits[BOMBERS]) == 0 && _myUnits[BOMBERS] > 0)
        oppCombatValue = 0;
    
    if ((_myUnits[SOLDIERS] + _myUnits[KNIGHTS] + _myUnits[PRIESTS] + _myUnits[BOMBERS]) == 0 && _oppUnits[KNIGHTS] > 0)
        myCombatValue = -40;
    
    if ((_oppUnits[SOLDIERS] + _oppUnits[KNIGHTS] + _oppUnits[PRIESTS] + _oppUnits[BOMBERS]) == 0 && _myUnits[KNIGHTS] > 0)
        oppCombatValue = floor(oppCombatValue * 0.25);
}
