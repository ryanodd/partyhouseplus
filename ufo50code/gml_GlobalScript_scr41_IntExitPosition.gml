function scr41_IntExitPosition(arg0)
{
    var intStartX, intStartY;
    
    switch (arg0)
    {
        case rm41_SmallWirePath:
            if (intExitY <= 432)
            {
                if (intExitX <= 1000)
                {
                    intStartX = 1224;
                    intStartY = 3732;
                }
                else
                {
                    intStartX = 5832;
                    intStartY = 3732;
                }
            }
            else if (intExitX <= 1296)
            {
                intStartX = 1536;
                intStartY = 3932;
            }
            else
            {
                intStartX = 5680;
                intStartY = 3932;
            }
            
            break;
        
        case rm41_SmallPiggyBank:
            if (intExitX <= 100)
            {
                intStartX = 3780;
                intStartY = 2768;
            }
            else
            {
                intStartX = 3464;
                intStartY = 3064;
            }
            
            break;
        
        case rm41_BookInterior:
            if (intExitY <= 300)
            {
                intStartX = 4112;
                intStartY = 2660;
            }
            else
            {
                intStartX = 4176;
                intStartY = 3044;
            }
            
            break;
        
        case rm41_Book2Interior:
            if (intExitY <= 300)
            {
                intStartX = 3584;
                intStartY = 1220;
            }
            else
            {
                intStartX = 3744;
                intStartY = 1604;
            }
            
            break;
        
        case rm41_AntNest:
            if (intExitY <= 700)
            {
                intStartX = 336;
                intStartY = 3572;
            }
            else
            {
                intStartX = 416;
                intStartY = 3924;
            }
            
            break;
        
        case rm41_SmallDrop:
            if (intExitX <= 1100)
            {
                if (intExitY <= 700)
                {
                    intStartX = 1568;
                    intStartY = 1620;
                }
                else
                {
                    intStartX = 1376;
                    intStartY = 2916;
                }
            }
            else if (intExitY <= 700)
            {
                intStartX = 3024;
                intStartY = 1876;
            }
            else
            {
                intStartX = 2768;
                intStartY = 2436;
            }
            
            break;
        
        case rm41_SmallPathToClock:
            if (intExitX > 1776)
            {
                intStartX = 3536;
                intStartY = 1140;
            }
            else
            {
                intStartX = 2000;
                intStartY = 852;
            }
            
            break;
        
        default:
            intStartX = intEntranceX;
            intStartY = intEntranceY + 4;
            break;
    }
    
    with (o41_Mini)
    {
        aX = intStartX;
        aY = intStartY;
        x = aX;
        y = aY;
    }
}
