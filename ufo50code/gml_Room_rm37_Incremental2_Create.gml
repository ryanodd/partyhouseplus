scrInitRoom();

with (oGame)
    fadeIn = true;

with (o37_Game)
{
    var numShipParts = 0;
    
    if (o37_Game.shipPart1 == 1)
        numShipParts += 1;
    
    if (o37_Game.shipPart2 == 1)
        numShipParts += 1;
    
    if (o37_Game.shipPart3 == 1)
        numShipParts += 1;
    
    var _createNozzlo = false;
    
    if (o37_Game.currRun > 0)
    {
        if (o37_Game.gold == 0 && numShipParts > 1)
            _createNozzlo = true;
    }
    else if (o37_Game.gold == 0 && numShipParts > 2)
    {
        _createNozzlo = true;
    }
    
    if (_createNozzlo)
    {
        nozzloLoc = rand(0, 8);
        
        if (nozzloLoc == 0)
            obj = instance_create(144, 1136, o37_eDarkPilot);
        else if (nozzloLoc == 1)
            obj = instance_create(208, 256, o37_eDarkPilot);
        else if (nozzloLoc == 2)
            obj = instance_create(592, 1952, o37_eDarkPilot);
        else if (nozzloLoc == 3)
            obj = instance_create(1728, 1824, o37_eDarkPilot);
        else if (nozzloLoc == 4)
            obj = instance_create(2016, 1120, o37_eDarkPilot);
        else if (nozzloLoc == 5)
            obj = instance_create(3072, 160, o37_eDarkPilot);
        else if (nozzloLoc == 6)
            obj = instance_create(3184, 1056, o37_eDarkPilot);
        else if (nozzloLoc == 7)
            obj = instance_create(3904, 400, o37_eDarkPilot);
        else if (nozzloLoc == 8)
            obj = instance_create(3840, 2032, o37_eDarkPilot);
        
        obj.currLoc = nozzloLoc;
    }
    
    scrDeactivateOutsideArea(areaX, areaY, areaWidth, areaHeight);
    instance_activate_object(o37__Water);
}
