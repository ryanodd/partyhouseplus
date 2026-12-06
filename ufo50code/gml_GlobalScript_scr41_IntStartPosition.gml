function scr41_IntStartPosition(arg0)
{
    var intStartX, intStartY;
    
    switch (arg0)
    {
        case rm41_SmallWirePath:
            if (intAtomX == 1 && intAtomY == 4)
            {
                if (intEntranceY >= 3584 && intEntranceY <= 3648)
                {
                    intStartX = 152;
                    intStartY = 240;
                }
                else if (intEntranceY >= 3680 && intEntranceY <= 3744)
                {
                    intStartX = 152;
                    intStartY = 320;
                }
                else
                {
                    intStartX = 1104;
                    intStartY = 692;
                }
            }
            
            if (intAtomX == 7 && intAtomY == 4)
            {
                if (intEntranceY >= 3584 && intEntranceY <= 3648)
                {
                    intStartX = 2904;
                    intStartY = 240;
                }
                else if (intEntranceY >= 3680 && intEntranceY <= 3744)
                {
                    intStartX = 2904;
                    intStartY = 320;
                }
                else
                {
                    intStartX = 2480;
                    intStartY = 692;
                }
            }
            
            break;
        
        case rm41_SmallPiggyBank:
            if (intEntranceY <= 2900)
            {
                intStartX = 392;
                intStartY = 0;
            }
            else
            {
                intStartX = 152;
                intStartY = 232;
            }
            
            break;
        
        case rm41_BookInterior:
            if (intEntranceY <= 2900)
            {
                intStartX = 144;
                intStartY = 100;
            }
            else
            {
                intStartX = 240;
                intStartY = 612;
            }
            
            break;
        
        case rm41_Book2Interior:
            if (intEntranceY <= 1400)
            {
                intStartX = 432;
                intStartY = 84;
            }
            else
            {
                intStartX = 704;
                intStartY = 596;
            }
            
            break;
        
        case rm41_AntNest:
            if (intEntranceY <= 3700)
            {
                intStartX = 80;
                intStartY = 516;
            }
            else
            {
                intStartX = 96;
                intStartY = 900;
            }
            
            break;
        
        case rm41_SmallDrop:
            if (intEntranceX <= 2100)
            {
                if (intEntranceY <= 2800)
                {
                    intStartX = 288;
                    intStartY = 148;
                }
                else
                {
                    intStartX = 96;
                    intStartY = 1540;
                }
            }
            else if (intEntranceY <= 2100)
            {
                intStartX = 2208;
                intStartY = 340;
            }
            else
            {
                intStartX = 1824;
                intStartY = 916;
            }
            
            break;
        
        case rm41_SmallPathToClock:
            if (intEntranceX > 2572)
            {
                intStartX = 3232;
                intStartY = 660;
            }
            else
            {
                intStartX = 576;
                intStartY = 276;
            }
            
            break;
        
        default:
            if (verify(o41_ExitManual))
            {
                intStartX = o41_ExitManual.x;
                intStartY = o41_ExitManual.y + 4;
            }
            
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
