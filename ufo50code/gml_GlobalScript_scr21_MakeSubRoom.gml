function scr21_MakeSubRoom(arg0)
{
    var map = "";
    
    if (arg0 == EASY || arg0 == SUPER_EASY)
    {
        var num = scrIRandomRange(1, 9);
        
        if (arg0 == SUPER_EASY)
            num = 5;
        
        switch (num)
        {
            case 1:
            case 2:
            case 3:
            case 4:
                var platCol = scrIRandomRange(0, 10);
                var platRow = scrIRandomRange(0, 5);
                
                for (var r = 0; r <= 5; r++)
                {
                    if (r != platRow)
                    {
                        map += "............";
                    }
                    else
                    {
                        for (c = 0; c < platCol; c++)
                            map += ".";
                        
                        map += "==";
                        var c = platCol + 2;
                        
                        while (c < 12)
                        {
                            map += ".";
                            c++;
                        }
                    }
                }
                
                break;
            
            case 5:
            case 6:
            case 7:
                var platCol = scrIRandomRange(0, 8);
                var platRow = scrIRandomRange(0, 5);
                
                for (var r = 0; r <= 5; r++)
                {
                    if (r != platRow)
                    {
                        map += "............";
                    }
                    else
                    {
                        for (c = 0; c < platCol; c++)
                            map += ".";
                        
                        map += "====";
                        var c = platCol + 4;
                        
                        while (c < 12)
                        {
                            map += ".";
                            c++;
                        }
                    }
                }
                
                break;
            
            case 8:
            case 9:
                var platCol = scrIRandomRange(0, 10);
                var platRow = scrIRandomRange(0, 5);
                
                for (var r = 0; r <= 5; r++)
                {
                    if (r != platRow)
                    {
                        map += "............";
                    }
                    else
                    {
                        for (c = 0; c < platCol; c++)
                            map += ".";
                        
                        map += "OO";
                        var c = platCol + 2;
                        
                        while (c < 12)
                        {
                            map += ".";
                            c++;
                        }
                    }
                }
                
                break;
        }
    }
    else if (arg0 == HARD)
    {
        var num = scrIRandomRange(1, 9);
        
        switch (num)
        {
            case 1:
            case 2:
                var platCol = scrIRandomRange(0, 10);
                var platRow = scrIRandomRange(0, 5);
                
                for (var r = 0; r <= 5; r++)
                {
                    if (r != platRow)
                    {
                        map += "............";
                    }
                    else
                    {
                        for (c = 0; c < platCol; c++)
                            map += ".";
                        
                        map += "==";
                        var c = platCol + 2;
                        
                        while (c < 12)
                        {
                            map += ".";
                            c++;
                        }
                    }
                }
                
                break;
            
            case 3:
            case 4:
                var platCol = scrIRandomRange(0, 11);
                var platRow = scrIRandomRange(0, 5);
                
                for (var r = 0; r <= 5; r++)
                {
                    if (r != platRow)
                    {
                        map += "............";
                    }
                    else
                    {
                        for (c = 0; c < platCol; c++)
                            map += ".";
                        
                        map += "O";
                        var c = platCol + 1;
                        
                        while (c < 12)
                        {
                            map += ".";
                            c++;
                        }
                    }
                }
                
                break;
            
            case 5:
            case 6:
                var platCol = scrIRandomRange(0, 10);
                var platRow = scrIRandomRange(0, 5);
                
                for (var r = 0; r <= 5; r++)
                {
                    if (r != platRow)
                    {
                        map += "............";
                    }
                    else
                    {
                        for (c = 0; c < platCol; c++)
                            map += ".";
                        
                        map += "--";
                        var c = platCol + 2;
                        
                        while (c < 12)
                        {
                            map += ".";
                            c++;
                        }
                    }
                }
                
                break;
            
            case 7:
                var platCol = scrIRandomRange(0, 10);
                var platRow = scrIRandomRange(0, 5);
                
                for (var r = 0; r <= 5; r++)
                {
                    if (r != platRow)
                    {
                        map += "............";
                    }
                    else
                    {
                        for (c = 0; c < platCol; c++)
                            map += ".";
                        
                        map += ">>";
                        var c = platCol + 2;
                        
                        while (c < 12)
                        {
                            map += ".";
                            c++;
                        }
                    }
                }
                
                break;
            
            case 8:
            case 9:
                map += "............";
                map += "............";
                map += "............";
                map += "............";
                map += "............";
                map += "............";
                break;
        }
    }
    else if (arg0 == RARE)
    {
        var num = scrIRandomRange(1, 60);
        
        switch (num)
        {
            case 1:
                map += "............";
                map += "............";
                map += ".OOO........";
                map += ".OOOOOOO....";
                map += "............";
                map += "............";
                break;
            
            case 2:
                map += "............";
                map += ".......OOOO.";
                map += ".......OOOO.";
                map += ".......OOOO.";
                map += "............";
                map += "............";
                break;
            
            case 3:
                map += "...OOO......";
                map += "............";
                map += ".........O..";
                map += ".........O..";
                map += "......OOOO..";
                map += "............";
                break;
            
            case 4:
                map += "............";
                map += "............";
                map += "...OOOOO....";
                map += "............";
                map += "............";
                map += "............";
                break;
            
            case 5:
                map += "............";
                map += "...OO.......";
                map += "............";
                map += "............";
                map += ".........OO.";
                map += "............";
                break;
            
            case 6:
                map += "............";
                map += "........OOO.";
                map += "......OOO...";
                map += "...OOOO.....";
                map += "............";
                map += "............";
                break;
            
            case 7:
                map += "............";
                map += "...OOO..OOO.";
                map += "............";
                map += "............";
                map += "............";
                map += "............";
                break;
            
            case 8:
                map += "............";
                map += "............";
                map += "..OOO.......";
                map += "..OOOOOO....";
                map += "............";
                map += "............";
                break;
            
            case 9:
                map += "............";
                map += ".......OOO..";
                map += ".......OOO..";
                map += ".......OOO..";
                map += ".......OOO..";
                map += "............";
                break;
            
            case 10:
                map += "...O........";
                map += "...O.....OO.";
                map += "...O.....OO.";
                map += "...OOOOOOOO.";
                map += "............";
                map += "............";
                break;
            
            case 11:
                map += "............";
                map += "............";
                map += "......OOOOO.";
                map += "............";
                map += "............";
                map += "............";
                break;
            
            case 12:
                map += "............";
                map += "........OO..";
                map += "............";
                map += "...OO.......";
                map += "............";
                map += "............";
                break;
            
            case 13:
                map += "............";
                map += "............";
                map += "...OOO......";
                map += ".....OOOO...";
                map += "............";
                map += "............";
                break;
            
            case 14:
                map += "...OOO..OOO.";
                map += "............";
                map += "............";
                map += "............";
                map += "......OOOOO.";
                map += "............";
                break;
            
            case 15:
                map += "............";
                map += "............";
                map += "............";
                map += "..OO........";
                map += "..OO........";
                map += "............";
                break;
            
            case 16:
                map += "............";
                map += ".......OO...";
                map += ".......OO...";
                map += "............";
                map += "............";
                map += "............";
                break;
            
            case 17:
                map += "............";
                map += "............";
                map += "............";
                map += "OOO.........";
                map += "OOO.........";
                map += "OOOOOOOOO...";
                break;
            
            case 18:
                map += "............";
                map += "........OOO.";
                map += "........OOO.";
                map += "........OOO.";
                map += "OOOOOOOOOOO.";
                map += "............";
                break;
            
            case 19:
                map += ".....OOO....";
                map += ".....OOO....";
                map += "..OOOOOOOOO.";
                map += "..OOOOOOOOO.";
                map += "............";
                map += "............";
                break;
            
            case 20:
                map += "....OO......";
                map += "............";
                map += "............";
                map += "............";
                map += "............";
                map += ".......OO...";
                break;
            
            case 21:
                map += "............";
                map += "......OOOO..";
                map += "......OO....";
                map += "......OO....";
                map += "..OOOOOO....";
                map += "............";
                break;
            
            case 22:
                map += "............";
                map += "...OOOOOOOO.";
                map += "............";
                map += "............";
                map += ".......==...";
                map += "............";
                break;
            
            case 23:
                map += "............";
                map += "............";
                map += "............";
                map += "==...--...==";
                map += "............";
                map += "............";
                break;
            
            case 24:
                map += "............";
                map += "............";
                map += "............";
                map += ".OO.......OO";
                map += ".OO.......OO";
                map += "............";
                break;
            
            case 25:
                map += "............";
                map += "...------...";
                map += "............";
                map += "............";
                map += "............";
                map += "............";
                break;
            
            case 26:
                map += "............";
                map += "............";
                map += "............";
                map += "............";
                map += "..OOOOO.....";
                map += "..OOOOO.....";
                break;
            
            case 27:
                map += "............";
                map += "............";
                map += "............";
                map += "............";
                map += "......======";
                map += "............";
                break;
            
            case 28:
                map += ".......OO...";
                map += ".......OO...";
                map += ".......OO...";
                map += ".......OO...";
                map += ".......OO...";
                map += ".......OO...";
                break;
            
            case 29:
                map += "............";
                map += "............";
                map += ".....----...";
                map += "............";
                map += "............";
                map += "............";
                break;
            
            case 30:
                map += "............";
                map += ".....OOOOOO.";
                map += ".........OO.";
                map += ".........OO.";
                map += ".........OO.";
                map += "...OOOOOOOO.";
                break;
            
            case 31:
                map += "....OOOOOOOO";
                map += "............";
                map += "............";
                map += "............";
                map += "............";
                map += "....OOOOOOOO";
                break;
            
            case 32:
                map += "............";
                map += "............";
                map += "...O........";
                map += "...O........";
                map += "............";
                map += "............";
                break;
            
            case 33:
                map += "............";
                map += "............";
                map += ".........O..";
                map += ".........O..";
                map += "............";
                map += "............";
                break;
            
            case 34:
                map += ".......O....";
                map += ".......O....";
                map += "............";
                map += "............";
                map += "............";
                map += "............";
                break;
            
            case 35:
                map += "............";
                map += "............";
                map += "............";
                map += "...OOOOOO...";
                map += "......OO....";
                map += "......OO....";
                break;
            
            case 36:
                map += "............";
                map += "............";
                map += ".....OOOOO..";
                map += "......OOO...";
                map += "......OO....";
                map += "............";
                break;
            
            case 37:
                map += "............";
                map += "............";
                map += ".....OOOOO..";
                map += ".....OOO....";
                map += "............";
                map += "............";
                break;
            
            case 38:
                map += ".OOOOOO.....";
                map += ".....OO.....";
                map += ".....OO.....";
                map += ".....OO.....";
                map += ".....OO.....";
                map += "............";
                break;
            
            case 39:
                map += "......OO....";
                map += "......OO....";
                map += "............";
                map += "............";
                map += "....OO......";
                map += "....OO......";
                break;
            
            case 40:
                map += "....OOOO....";
                map += "....OOOO....";
                map += "....OOOO....";
                map += "............";
                map += "............";
                map += ".....>>.....";
                break;
            
            case 41:
                map += "............";
                map += "......>>..OO";
                map += "............";
                map += "............";
                map += "............";
                map += "............";
                break;
            
            case 42:
                map += "............";
                map += "............";
                map += "............";
                map += "............";
                map += "OO>>......OO";
                map += "OO........OO";
                break;
            
            case 43:
                map += "............";
                map += "OO..........";
                map += "OOOO........";
                map += ".OOO........";
                map += "..OO........";
                map += "............";
                break;
            
            case 44:
                map += "............";
                map += "............";
                map += ".....OOOO...";
                map += ".....OOOO...";
                map += "...--OOOO...";
                map += ".......OO--.";
                break;
            
            case 45:
                map += "............";
                map += "....O--O....";
                map += "............";
                map += "............";
                map += "............";
                map += "............";
                break;
            
            default:
                var platLength = scrChoose(6, 8, 10, 12);
                var platRow = scrIRandomRange(1, 5);
                var platCol = scrIRandomRange(0, 12 - platLength);
                var pigPos = scrIRandomRange(platCol + 1, (platCol + platLength) - 1);
                var useBlocks = scrChoose(false, false, true);
                
                for (var r = 0; r <= 5; r++)
                {
                    if (r == platRow)
                    {
                        for (c = 0; c < platCol; c++)
                            map += ".";
                        
                        if (!useBlocks)
                        {
                            for (c = platCol; c < (platCol + platLength); c += 2)
                                map += "==";
                        }
                        else
                        {
                            for (c = platCol; c < (platCol + platLength); c += 2)
                                map += "OO";
                        }
                        
                        var c = platCol + platLength + 2;
                        
                        while (c < 12)
                        {
                            map += ".";
                            c++;
                        }
                    }
                    else if (r == (platRow - 1))
                    {
                        for (c = 0; c < pigPos; c++)
                            map += ".";
                        
                        map += "P";
                        var c = pigPos + 1;
                        
                        while (c < 12)
                        {
                            map += ".";
                            c++;
                        }
                    }
                    else if (r != platRow)
                    {
                        map += "............";
                    }
                }
                
                break;
        }
    }
    else if (arg0 == STARTING)
    {
        var platLength = scrChoose(8, 10, 12);
        var platRow = scrIRandomRange(1, 5);
        var platCol = scrIRandomRange(0, 12 - platLength);
        var walPos = scrIRandomRange(platCol + 1, (platCol + platLength) - 1);
        
        for (var r = 0; r <= 5; r++)
        {
            if (r == platRow)
            {
                for (c = 0; c < platCol; c++)
                    map += ".";
                
                for (c = platCol; c < (platCol + platLength); c += 2)
                    map += "++";
                
                var c = platCol + platLength + 2;
                
                while (c < 12)
                {
                    map += ".";
                    c++;
                }
            }
            else if (r == (platRow - 1))
            {
                for (c = 0; c < walPos; c++)
                    map += ".";
                
                map += "W";
                var c = walPos + 1;
                
                while (c < 12)
                {
                    map += ".";
                    c++;
                }
            }
            else if (r != platRow)
            {
                map += "............";
            }
        }
    }
    else if (arg0 == ENDING)
    {
        var platRow = scrIRandomRange(1, 5);
        var platCol = scrIRandomRange(0, 10);
        var useBlocks = scrChoose(false, false, true);
        
        for (var r = 0; r <= 5; r++)
        {
            if (r == platRow)
            {
                for (c = 0; c < platCol; c++)
                    map += ".";
                
                if (!useBlocks)
                {
                    for (c = platCol; c < (platCol + 2); c += 2)
                        map += "++";
                }
                else
                {
                    for (c = platCol; c < (platCol + 2); c += 2)
                        map += "@@";
                }
                
                var c = platCol + 2 + 2;
                
                while (c < 12)
                {
                    map += ".";
                    c++;
                }
            }
            else if (r == (platRow - 1))
            {
                for (c = 0; c < platCol; c++)
                    map += ".";
                
                map += "X";
                var c = platCol + 1;
                
                while (c < 12)
                {
                    map += ".";
                    c++;
                }
            }
            else if (r != platRow)
            {
                map += "............";
            }
        }
    }
    
    return map;
}
