function scr50_InitTransfer()
{
    transfer = true;
    
    for (var i = 0; i < NUM_UNITS; i++)
        movingUnits[i] = 0;
    
    var loc = map[fromX][fromY];
    transY = NUM_UNITS;
    holdLeftTimer = 0;
    holdRightTimer = 0;
}
