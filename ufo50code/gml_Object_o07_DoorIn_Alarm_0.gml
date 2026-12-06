switch (room)
{
    case rm07_GravGuns:
        myArea = ds_grid_get(o07__Game.areaGrid, x div o07__Game.screenWidth, y div o07__Game.screenHeight);
        
        if (myArea == 0)
            areaTo = 5000;
        
        if (myArea == 5)
            areaTo = 1000;
        
        if (myArea == 1000)
            areaTo = 5;
        
        if (myArea == 127)
            areaTo = 1001;
        
        if (myArea == 1001)
            areaTo = 127;
        
        if (myArea == 19)
            areaTo = 1002;
        
        if (myArea == 1002)
            areaTo = 19;
        
        break;
    
    case rm07_GravGuns2:
        myArea = ds_grid_get(o07__Game.areaGrid, x div o07__Game.screenWidth, y div o07__Game.screenHeightEx);
        
        if (myArea == 50)
            areaTo = 2002;
        
        if (myArea == 2002)
            areaTo = 50;
        
        if (myArea == 37)
            areaTo = 2001;
        
        if (myArea == 2001)
            areaTo = 37;
        
        if (myArea == 61)
            areaTo = 2000;
        
        if (myArea == 2000)
            areaTo = 61;
        
        break;
    
    case rm07_GravGuns3:
        myArea = ds_grid_get(o07__Game.areaGrid, x div o07__Game.screenWidth, y div o07__Game.screenHeightEx);
        
        if (myArea == 85)
            areaTo = 3002;
        
        if (myArea == 3002)
            areaTo = 85;
        
        if (myArea == 96)
            areaTo = 3001;
        
        if (myArea == 3001)
            areaTo = 96;
        
        if (myArea == 104)
            areaTo = 3000;
        
        if (myArea == 3000)
            areaTo = 104;
        
        if (myArea == 108)
            areaTo = 3003;
        
        if (myArea == 3003)
            areaTo = 108;
        
        break;
    
    case rm07_GravGuns4:
        myArea = ds_grid_get(o07__Game.areaGrid, x div o07__Game.screenWidth, y div o07__Game.screenHeightEx);
        
        if (myArea == 119)
            areaTo = 4000;
        
        if (myArea == 4000)
            areaTo = 119;
        
        break;
}
