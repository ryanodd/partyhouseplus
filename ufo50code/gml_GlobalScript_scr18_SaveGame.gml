function scr18_SaveGame(arg0)
{
    if (arg0 == 99)
    {
        with (o18__Game)
        {
            scrSetGoal(global.GOLD_WIN, -1);
            scrSetGoal(global.CHERRY_WIN, -1);
            scrSetGoal(global.GARDEN_WIN, -1);
        }
        
        return false;
    }
    else if (arg0 == 0)
    {
        with (o18__Game)
        {
            scrWriteReal("playerType", playerType);
            var numComplete = 0;
            
            for (var i = 0; i < 50; i++)
            {
                scrWriteReal("mapComplete" + string(i), mapComplete[i]);
                
                if (mapComplete[i] > 0)
                    numComplete++;
            }
            
            scrWriteReal("numMoves", numMoves);
            scrWriteReal("numUndos", numUndos);
            scrSetRecord(false, numComplete);
            scrSetRecord(true, numComplete);
            scrSetDetail(1, numUndos);
            
            if (currLevel > 50)
            {
                customLevelStr = "";
                
                for (var i = 0; i < 192; i++)
                {
                    switch (mapEdit[i])
                    {
                        case 0:
                            customLevelStr += "0";
                            break;
                        
                        case 1:
                            customLevelStr += "1";
                            break;
                        
                        case 2:
                            customLevelStr += "2";
                            break;
                        
                        case 3:
                            customLevelStr += "3";
                            break;
                        
                        case 4:
                            customLevelStr += "4";
                            break;
                        
                        case 5:
                            customLevelStr += "5";
                            break;
                        
                        case 6:
                            customLevelStr += "6";
                            break;
                        
                        case 7:
                            customLevelStr += "7";
                            break;
                        
                        case 8:
                            customLevelStr += "8";
                            break;
                        
                        case 9:
                            customLevelStr += "9";
                            break;
                        
                        case 10:
                            customLevelStr += "A";
                            break;
                        
                        case 11:
                            customLevelStr += "B";
                            break;
                        
                        case 12:
                            customLevelStr += "C";
                            break;
                        
                        case 13:
                            customLevelStr += "D";
                            break;
                        
                        case 14:
                            customLevelStr += "E";
                            break;
                        
                        case 15:
                            customLevelStr += "F";
                            break;
                        
                        case 16:
                            customLevelStr += "G";
                            break;
                        
                        case 17:
                            customLevelStr += "H";
                            break;
                        
                        case 18:
                            customLevelStr += "I";
                            break;
                        
                        case 19:
                            customLevelStr += "J";
                            break;
                        
                        case 20:
                            customLevelStr += "K";
                            break;
                        
                        case 21:
                            customLevelStr += "L";
                            break;
                        
                        case 22:
                            customLevelStr += "M";
                            break;
                        
                        case 23:
                            customLevelStr += "N";
                            break;
                        
                        case 24:
                            customLevelStr += "O";
                            break;
                        
                        case 25:
                            customLevelStr += "P";
                            break;
                        
                        case 26:
                            customLevelStr += "Q";
                            break;
                        
                        case 27:
                            customLevelStr += "R";
                            break;
                        
                        case 28:
                            customLevelStr += "S";
                            break;
                    }
                }
                
                scrWriteString("customLevel" + string(currLevel), customLevelStr);
            }
        }
        
        return true;
    }
    else if (arg0 == 1)
    {
        with (o18__Game)
        {
            newGameStarted = scrReadNewGameStatus();
            numMoves = scrReadReal("numMoves", 0);
            numUndos = scrReadReal("numUndos", 0);
            playerType = scrReadReal("playerType", 0);
            levelsCompleted = 0;
            
            for (var i = 0; i < 50; i++)
            {
                mapComplete[i] = scrReadReal("mapComplete" + string(i), 0);
                
                if (mapComplete[i] == 1)
                    levelsCompleted++;
            }
            
            if (currLevel > 50)
            {
                customLevelStr = "";
                customLevelStr = scrReadString("customLevel" + string(currLevel), "000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000");
                
                for (var i = 0; i < 192; i++)
                {
                    var str = string_char_at(customLevelStr, i + 1);
                    
                    if (str == "0")
                        mapEdit[i] = 0;
                    else if (str == "1")
                        mapEdit[i] = 1;
                    else if (str == "2")
                        mapEdit[i] = 2;
                    else if (str == "3")
                        mapEdit[i] = 3;
                    else if (str == "4")
                        mapEdit[i] = 4;
                    else if (str == "5")
                        mapEdit[i] = 5;
                    else if (str == "6")
                        mapEdit[i] = 6;
                    else if (str == "7")
                        mapEdit[i] = 7;
                    else if (str == "8")
                        mapEdit[i] = 8;
                    else if (str == "9")
                        mapEdit[i] = 9;
                    else if (str == "A")
                        mapEdit[i] = 10;
                    else if (str == "B")
                        mapEdit[i] = 11;
                    else if (str == "C")
                        mapEdit[i] = 12;
                    else if (str == "D")
                        mapEdit[i] = 13;
                    else if (str == "E")
                        mapEdit[i] = 14;
                    else if (str == "F")
                        mapEdit[i] = 15;
                    else if (str == "G")
                        mapEdit[i] = 16;
                    else if (str == "H")
                        mapEdit[i] = 17;
                    else if (str == "I")
                        mapEdit[i] = 18;
                    else if (str == "J")
                        mapEdit[i] = 19;
                    else if (str == "K")
                        mapEdit[i] = 20;
                    else if (str == "L")
                        mapEdit[i] = 21;
                    else if (str == "M")
                        mapEdit[i] = 22;
                    else if (str == "N")
                        mapEdit[i] = 23;
                    else if (str == "O")
                        mapEdit[i] = 24;
                    else if (str == "P")
                        mapEdit[i] = 25;
                    else if (str == "Q")
                        mapEdit[i] = 26;
                    else if (str == "R")
                        mapEdit[i] = 27;
                    else if (str == "S")
                        mapEdit[i] = 28;
                }
            }
        }
    }
}

return false;
