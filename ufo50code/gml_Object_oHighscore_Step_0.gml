if (state == 0)
{
    scrOpenCurrFile();
    
    if (global.arcadeCabinetMode)
    {
        hstable[0][0] = scrReadString("HS 0 NAME", "---");
        hstable[1][0] = scrReadString("HS 1 NAME", "---");
        hstable[2][0] = scrReadString("HS 2 NAME", "---");
        hstable[3][0] = scrReadString("HS 3 NAME", "---");
        hstable[4][0] = scrReadString("HS 4 NAME", "---");
        hstable[5][0] = scrReadString("HS 5 NAME", "---");
        hstable[6][0] = scrReadString("HS 6 NAME", "---");
        hstable[7][0] = scrReadString("HS 7 NAME", "---");
        hstable[8][0] = scrReadString("HS 8 NAME", "---");
        hstable[9][0] = scrReadString("HS 9 NAME", "---");
        hstable[0][1] = scrReadReal("HS 0 SCORE", 0);
        hstable[1][1] = scrReadReal("HS 1 SCORE", 0);
        hstable[2][1] = scrReadReal("HS 2 SCORE", 0);
        hstable[3][1] = scrReadReal("HS 3 SCORE", 0);
        hstable[4][1] = scrReadReal("HS 4 SCORE", 0);
        hstable[5][1] = scrReadReal("HS 5 SCORE", 0);
        hstable[6][1] = scrReadReal("HS 6 SCORE", 0);
        hstable[7][1] = scrReadReal("HS 7 SCORE", 0);
        hstable[8][1] = scrReadReal("HS 8 SCORE", 0);
        hstable[9][1] = scrReadReal("HS 9 SCORE", 0);
    }
    else if (game == 3)
    {
        hstable[0][0] = scrReadString("HS 0 NAME", scrStringManual("game_hs_3_1", 0));
        hstable[1][0] = scrReadString("HS 1 NAME", scrStringManual("game_hs_3_2", 0));
        hstable[2][0] = scrReadString("HS 2 NAME", scrStringManual("game_hs_3_3", 0));
        hstable[3][0] = scrReadString("HS 3 NAME", scrStringManual("game_hs_3_4", 0));
        hstable[4][0] = scrReadString("HS 4 NAME", scrStringManual("game_hs_3_5", 0));
        hstable[5][0] = scrReadString("HS 5 NAME", scrStringManual("game_hs_3_6", 0));
        hstable[6][0] = scrReadString("HS 6 NAME", scrStringManual("game_hs_3_7", 0));
        hstable[7][0] = scrReadString("HS 7 NAME", scrStringManual("game_hs_3_8", 0));
        hstable[8][0] = scrReadString("HS 8 NAME", scrStringManual("game_hs_3_9", 0));
        hstable[9][0] = scrReadString("HS 9 NAME", scrStringManual("game_hs_3_10", 0));
        hstable[0][1] = scrReadReal("HS 0 SCORE", 25000);
        hstable[1][1] = scrReadReal("HS 1 SCORE", 20000);
        hstable[2][1] = scrReadReal("HS 2 SCORE", 15000);
        hstable[3][1] = scrReadReal("HS 3 SCORE", 10000);
        hstable[4][1] = scrReadReal("HS 4 SCORE", 5000);
        hstable[5][1] = scrReadReal("HS 5 SCORE", 4000);
        hstable[6][1] = scrReadReal("HS 6 SCORE", 3000);
        hstable[7][1] = scrReadReal("HS 7 SCORE", 2000);
        hstable[8][1] = scrReadReal("HS 8 SCORE", 1000);
        hstable[9][1] = scrReadReal("HS 9 SCORE", 500);
    }
    else if (game == 17)
    {
        hstable[0][0] = scrReadString("HS 0 NAME", scrStringManual("game_hs_17_1", 0));
        hstable[1][0] = scrReadString("HS 1 NAME", scrStringManual("game_hs_17_2", 0));
        hstable[2][0] = scrReadString("HS 2 NAME", scrStringManual("game_hs_17_3", 0));
        hstable[3][0] = scrReadString("HS 3 NAME", scrStringManual("game_hs_17_4", 0));
        hstable[4][0] = scrReadString("HS 4 NAME", scrStringManual("game_hs_17_5", 0));
        hstable[5][0] = scrReadString("HS 5 NAME", scrStringManual("game_hs_17_6", 0));
        hstable[6][0] = scrReadString("HS 6 NAME", scrStringManual("game_hs_17_7", 0));
        hstable[7][0] = scrReadString("HS 7 NAME", scrStringManual("game_hs_17_8", 0));
        hstable[8][0] = scrReadString("HS 8 NAME", scrStringManual("game_hs_17_9", 0));
        hstable[9][0] = scrReadString("HS 9 NAME", scrStringManual("game_hs_17_10", 0));
        hstable[0][1] = scrReadReal("HS 0 SCORE", 300000);
        hstable[1][1] = scrReadReal("HS 1 SCORE", 200000);
        hstable[2][1] = scrReadReal("HS 2 SCORE", 100000);
        hstable[3][1] = scrReadReal("HS 3 SCORE", 80000);
        hstable[4][1] = scrReadReal("HS 4 SCORE", 60000);
        hstable[5][1] = scrReadReal("HS 5 SCORE", 50000);
        hstable[6][1] = scrReadReal("HS 6 SCORE", 40000);
        hstable[7][1] = scrReadReal("HS 7 SCORE", 30000);
        hstable[8][1] = scrReadReal("HS 8 SCORE", 20000);
        hstable[9][1] = scrReadReal("HS 9 SCORE", 10000);
    }
    else if (game == 24)
    {
        hstable[0][0] = scrReadString("HS 0 NAME", scrStringManual("game_hs_24_1", 0));
        hstable[1][0] = scrReadString("HS 1 NAME", scrStringManual("game_hs_24_2", 0));
        hstable[2][0] = scrReadString("HS 2 NAME", scrStringManual("game_hs_24_3", 0));
        hstable[3][0] = scrReadString("HS 3 NAME", scrStringManual("game_hs_24_4", 0));
        hstable[4][0] = scrReadString("HS 4 NAME", scrStringManual("game_hs_24_5", 0));
        hstable[5][0] = scrReadString("HS 5 NAME", scrStringManual("game_hs_24_6", 0));
        hstable[6][0] = scrReadString("HS 6 NAME", scrStringManual("game_hs_24_7", 0));
        hstable[7][0] = scrReadString("HS 7 NAME", scrStringManual("game_hs_24_8", 0));
        hstable[8][0] = scrReadString("HS 8 NAME", scrStringManual("game_hs_24_9", 0));
        hstable[9][0] = scrReadString("HS 9 NAME", scrStringManual("game_hs_24_10", 0));
        hstable[0][1] = scrReadReal("HS 0 SCORE", 50000);
        hstable[1][1] = scrReadReal("HS 1 SCORE", 40000);
        hstable[2][1] = scrReadReal("HS 2 SCORE", 30000);
        hstable[3][1] = scrReadReal("HS 3 SCORE", 20000);
        hstable[4][1] = scrReadReal("HS 4 SCORE", 10000);
        hstable[5][1] = scrReadReal("HS 5 SCORE", 7500);
        hstable[6][1] = scrReadReal("HS 6 SCORE", 5000);
        hstable[7][1] = scrReadReal("HS 7 SCORE", 2500);
        hstable[8][1] = scrReadReal("HS 8 SCORE", 1000);
        hstable[9][1] = scrReadReal("HS 9 SCORE", 500);
    }
    else if (game == 26)
    {
        hstable[0][0] = scrReadString("HS 0 NAME", scrStringManual("game_hs_26_1", 0));
        hstable[1][0] = scrReadString("HS 1 NAME", scrStringManual("game_hs_26_2", 0));
        hstable[2][0] = scrReadString("HS 2 NAME", scrStringManual("game_hs_26_3", 0));
        hstable[3][0] = scrReadString("HS 3 NAME", scrStringManual("game_hs_26_4", 0));
        hstable[4][0] = scrReadString("HS 4 NAME", scrStringManual("game_hs_26_5", 0));
        hstable[5][0] = scrReadString("HS 5 NAME", scrStringManual("game_hs_26_6", 0));
        hstable[6][0] = scrReadString("HS 6 NAME", scrStringManual("game_hs_26_7", 0));
        hstable[7][0] = scrReadString("HS 7 NAME", scrStringManual("game_hs_26_8", 0));
        hstable[8][0] = scrReadString("HS 8 NAME", scrStringManual("game_hs_26_9", 0));
        hstable[9][0] = scrReadString("HS 9 NAME", scrStringManual("game_hs_26_10", 0));
        hstable[0][1] = scrReadReal("HS 0 SCORE", 150000);
        hstable[1][1] = scrReadReal("HS 1 SCORE", 100000);
        hstable[2][1] = scrReadReal("HS 2 SCORE", 75000);
        hstable[3][1] = scrReadReal("HS 3 SCORE", 50000);
        hstable[4][1] = scrReadReal("HS 4 SCORE", 25000);
        hstable[5][1] = scrReadReal("HS 5 SCORE", 10000);
        hstable[6][1] = scrReadReal("HS 6 SCORE", 5000);
        hstable[7][1] = scrReadReal("HS 7 SCORE", 2000);
        hstable[8][1] = scrReadReal("HS 8 SCORE", 1000);
        hstable[9][1] = scrReadReal("HS 9 SCORE", 500);
    }
    else if (game == 27)
    {
        hstable[0][0] = scrReadString("HS 0 NAME", scrStringManual("game_hs_27_1", 0));
        hstable[1][0] = scrReadString("HS 1 NAME", scrStringManual("game_hs_27_2", 0));
        hstable[2][0] = scrReadString("HS 2 NAME", scrStringManual("game_hs_27_3", 0));
        hstable[3][0] = scrReadString("HS 3 NAME", scrStringManual("game_hs_27_4", 0));
        hstable[4][0] = scrReadString("HS 4 NAME", scrStringManual("game_hs_27_5", 0));
        hstable[5][0] = scrReadString("HS 5 NAME", scrStringManual("game_hs_27_6", 0));
        hstable[6][0] = scrReadString("HS 6 NAME", scrStringManual("game_hs_27_7", 0));
        hstable[7][0] = scrReadString("HS 7 NAME", scrStringManual("game_hs_27_8", 0));
        hstable[8][0] = scrReadString("HS 8 NAME", scrStringManual("game_hs_27_9", 0));
        hstable[9][0] = scrReadString("HS 9 NAME", scrStringManual("game_hs_27_10", 0));
        hstable[0][1] = scrReadReal("HS 0 SCORE", 20000);
        hstable[1][1] = scrReadReal("HS 1 SCORE", 10000);
        hstable[2][1] = scrReadReal("HS 2 SCORE", 8000);
        hstable[3][1] = scrReadReal("HS 3 SCORE", 7000);
        hstable[4][1] = scrReadReal("HS 4 SCORE", 6000);
        hstable[5][1] = scrReadReal("HS 5 SCORE", 5000);
        hstable[6][1] = scrReadReal("HS 6 SCORE", 4000);
        hstable[7][1] = scrReadReal("HS 7 SCORE", 3000);
        hstable[8][1] = scrReadReal("HS 8 SCORE", 2000);
        hstable[9][1] = scrReadReal("HS 9 SCORE", 1000);
    }
    else if (game == 34)
    {
        hstable[0][0] = scrReadString("HS 0 NAME", scrStringManual("game_hs_34_1", 0));
        hstable[1][0] = scrReadString("HS 1 NAME", scrStringManual("game_hs_34_2", 0));
        hstable[2][0] = scrReadString("HS 2 NAME", scrStringManual("game_hs_34_3", 0));
        hstable[3][0] = scrReadString("HS 3 NAME", scrStringManual("game_hs_34_4", 0));
        hstable[4][0] = scrReadString("HS 4 NAME", scrStringManual("game_hs_34_5", 0));
        hstable[5][0] = scrReadString("HS 5 NAME", scrStringManual("game_hs_34_6", 0));
        hstable[6][0] = scrReadString("HS 6 NAME", scrStringManual("game_hs_34_7", 0));
        hstable[7][0] = scrReadString("HS 7 NAME", scrStringManual("game_hs_34_8", 0));
        hstable[8][0] = scrReadString("HS 8 NAME", scrStringManual("game_hs_34_9", 0));
        hstable[9][0] = scrReadString("HS 9 NAME", scrStringManual("game_hs_34_10", 0));
        hstable[0][1] = scrReadReal("HS 0 SCORE", 16000);
        hstable[1][1] = scrReadReal("HS 1 SCORE", 12000);
        hstable[2][1] = scrReadReal("HS 2 SCORE", 8000);
        hstable[3][1] = scrReadReal("HS 3 SCORE", 6000);
        hstable[4][1] = scrReadReal("HS 4 SCORE", 5000);
        hstable[5][1] = scrReadReal("HS 5 SCORE", 4000);
        hstable[6][1] = scrReadReal("HS 6 SCORE", 3000);
        hstable[7][1] = scrReadReal("HS 7 SCORE", 2000);
        hstable[8][1] = scrReadReal("HS 8 SCORE", 1500);
        hstable[9][1] = scrReadReal("HS 9 SCORE", 1000);
    }
    else if (game == 46)
    {
        hstable[0][0] = scrReadString("HS 0 NAME", scrStringManual("game_hs_46_1", 0));
        hstable[1][0] = scrReadString("HS 1 NAME", scrStringManual("game_hs_46_2", 0));
        hstable[2][0] = scrReadString("HS 2 NAME", scrStringManual("game_hs_46_3", 0));
        hstable[3][0] = scrReadString("HS 3 NAME", scrStringManual("game_hs_46_4", 0));
        hstable[4][0] = scrReadString("HS 4 NAME", scrStringManual("game_hs_46_5", 0));
        hstable[5][0] = scrReadString("HS 5 NAME", scrStringManual("game_hs_46_6", 0));
        hstable[6][0] = scrReadString("HS 6 NAME", scrStringManual("game_hs_46_7", 0));
        hstable[7][0] = scrReadString("HS 7 NAME", scrStringManual("game_hs_46_8", 0));
        hstable[8][0] = scrReadString("HS 8 NAME", scrStringManual("game_hs_46_9", 0));
        hstable[9][0] = scrReadString("HS 9 NAME", scrStringManual("game_hs_46_10", 0));
        hstable[0][1] = scrReadReal("HS 0 SCORE", 100000);
        hstable[1][1] = scrReadReal("HS 1 SCORE", 80000);
        hstable[2][1] = scrReadReal("HS 2 SCORE", 60000);
        hstable[3][1] = scrReadReal("HS 3 SCORE", 40000);
        hstable[4][1] = scrReadReal("HS 4 SCORE", 20000);
        hstable[5][1] = scrReadReal("HS 5 SCORE", 10000);
        hstable[6][1] = scrReadReal("HS 6 SCORE", 8000);
        hstable[7][1] = scrReadReal("HS 7 SCORE", 4000);
        hstable[8][1] = scrReadReal("HS 8 SCORE", 2000);
        hstable[9][1] = scrReadReal("HS 9 SCORE", 1000);
    }
    else if (game == 47)
    {
        hstable[0][0] = scrReadString("HS 0 NAME", scrStringManual("game_hs_47_1", 0));
        hstable[1][0] = scrReadString("HS 1 NAME", scrStringManual("game_hs_47_2", 0));
        hstable[2][0] = scrReadString("HS 2 NAME", scrStringManual("game_hs_47_3", 0));
        hstable[3][0] = scrReadString("HS 3 NAME", scrStringManual("game_hs_47_4", 0));
        hstable[4][0] = scrReadString("HS 4 NAME", scrStringManual("game_hs_47_5", 0));
        hstable[5][0] = scrReadString("HS 5 NAME", scrStringManual("game_hs_47_6", 0));
        hstable[6][0] = scrReadString("HS 6 NAME", scrStringManual("game_hs_47_7", 0));
        hstable[7][0] = scrReadString("HS 7 NAME", scrStringManual("game_hs_47_8", 0));
        hstable[8][0] = scrReadString("HS 8 NAME", scrStringManual("game_hs_47_9", 0));
        hstable[9][0] = scrReadString("HS 9 NAME", scrStringManual("game_hs_47_10", 0));
        hstable[0][1] = scrReadReal("HS 0 SCORE", 300000);
        hstable[1][1] = scrReadReal("HS 1 SCORE", 200000);
        hstable[2][1] = scrReadReal("HS 2 SCORE", 100000);
        hstable[3][1] = scrReadReal("HS 3 SCORE", 50000);
        hstable[4][1] = scrReadReal("HS 4 SCORE", 40000);
        hstable[5][1] = scrReadReal("HS 5 SCORE", 30000);
        hstable[6][1] = scrReadReal("HS 6 SCORE", 20000);
        hstable[7][1] = scrReadReal("HS 7 SCORE", 10000);
        hstable[8][1] = scrReadReal("HS 8 SCORE", 5000);
        hstable[9][1] = scrReadReal("HS 9 SCORE", 2500);
    }
    else if (game == 49)
    {
        hstable[0][0] = scrReadString("HS 0 NAME", scrStringManual("game_hs_49_1", 0));
        hstable[1][0] = scrReadString("HS 1 NAME", scrStringManual("game_hs_49_2", 0));
        hstable[2][0] = scrReadString("HS 2 NAME", scrStringManual("game_hs_49_3", 0));
        hstable[3][0] = scrReadString("HS 3 NAME", scrStringManual("game_hs_49_4", 0));
        hstable[4][0] = scrReadString("HS 4 NAME", scrStringManual("game_hs_49_5", 0));
        hstable[5][0] = scrReadString("HS 5 NAME", scrStringManual("game_hs_49_6", 0));
        hstable[6][0] = scrReadString("HS 6 NAME", scrStringManual("game_hs_49_7", 0));
        hstable[7][0] = scrReadString("HS 7 NAME", scrStringManual("game_hs_49_8", 0));
        hstable[8][0] = scrReadString("HS 8 NAME", scrStringManual("game_hs_49_9", 0));
        hstable[9][0] = scrReadString("HS 9 NAME", scrStringManual("game_hs_49_10", 0));
        hstable[0][1] = scrReadReal("HS 0 SCORE", 400);
        hstable[1][1] = scrReadReal("HS 1 SCORE", 360);
        hstable[2][1] = scrReadReal("HS 2 SCORE", 320);
        hstable[3][1] = scrReadReal("HS 3 SCORE", 280);
        hstable[4][1] = scrReadReal("HS 4 SCORE", 240);
        hstable[5][1] = scrReadReal("HS 5 SCORE", 200);
        hstable[6][1] = scrReadReal("HS 6 SCORE", 160);
        hstable[7][1] = scrReadReal("HS 7 SCORE", 120);
        hstable[8][1] = scrReadReal("HS 8 SCORE", 80);
        hstable[9][1] = scrReadReal("HS 9 SCORE", 40);
    }
    else
    {
        for (var i = 0; i < 10; i++)
        {
            hstable[i][0] = scrReadString("HS " + string(i) + " NAME", "ABC");
            hstable[i][1] = scrReadReal("HS " + string(i) + " SCORE", 10 * (10 - i));
        }
    }
    
    handlePrev[0] = scrReadStringManual(0, "HS NAME PREV P1", "NONE");
    handlePrev[1] = scrReadStringManual(0, "HS NAME PREV P2", "NONE");
    highScoreRank = scrReadRealManual(0, "highScoreRank" + string(global.currGameID), 11);
    scrCloseCurrFile();
    state = 1;
}

persistent = false;

if (t++ == 4)
    t = 0;

if (state == 1)
{
    if (newScore[0] > hstable[9][1] || newScore[1] > hstable[9][1])
    {
        for (var i = 0; i < 2; i++)
        {
            if (newScore[i] > hstable[9][1])
            {
                for (var j = 9; j >= 0; j--)
                {
                    if (newScore[i] > hstable[j][1])
                        newPos[i]--;
                    else
                        break;
                }
                
                for (var j = 9; j > newPos[i]; j--)
                {
                    hstable[j][0] = hstable[j - 1][0];
                    hstable[j][1] = hstable[j - 1][1];
                }
                
                hstable[newPos[i]][0] = "   ";
                hstable[newPos[i]][1] = newScore[i];
                
                if (handlePrev[i] != "NONE")
                {
                    letter[i][0] = ord(string_char_at(handlePrev[i], 1));
                    letter[i][1] = ord(string_char_at(handlePrev[i], 2));
                    letter[i][2] = ord(string_char_at(handlePrev[i], 3));
                    sel[i] = letter[i][2];
                    sel2[i] = 2;
                }
                
                if (newPos[i] < highScoreRank)
                    highScoreRank = newPos[i] + 1;
                
                playerRankAch = newPos[i];
            }
        }
        
        if (newScore[1] > newScore[0])
            newPos[0]++;
        
        state = 10;
    }
    else
    {
        state = 20;
    }
}
else if (state == 10)
{
    for (var i = 0; i < 2; i++)
    {
        if (newPos[i] < 10 && done[i] == 0)
        {
            scrGetInput(i);
            var _selPrevious = sel[i];
            
            if (tt[i]++ == 8)
                tt[i] = 0;
            
            if (pressLeft)
                sel[i]--;
            else if (pressRight)
                sel[i]++;
            
            if (holdRight)
            {
                if (selBuffer[i] < 15)
                    selBuffer[i]++;
                else if (t == 0)
                    sel[i]++;
            }
            else if (holdLeft)
            {
                if (selBuffer[i] < 15)
                    selBuffer[i]++;
                else if (t == 0)
                    sel[i]--;
            }
            else
            {
                selBuffer[i] = 0;
            }
            
            if (sel[i] == 91)
                sel[i] = 46;
            else if (sel[i] == 58)
                sel[i] = 65;
            else if (sel[i] == 64)
                sel[i] = 57;
            else if (sel[i] == 45)
                sel[i] = 90;
            
            if (sel[i] != _selPrevious)
                scrSfx(soundNavi[currentSoundSet], 10);
            
            letter[i][sel2[i]] = sel[i];
            
            if (fire2pressed)
            {
                if (sel2[i] < 2)
                {
                    scrSfx(soundSelect[currentSoundSet], 20);
                    sel2[i]++;
                }
                else
                {
                    scrSfx(soundFinish[currentSoundSet], 30);
                    tt[i] = 0;
                    done[i] = 1;
                }
            }
            else if (fire1pressed)
            {
                if (sel2[i] > 0)
                {
                    scrSfx(soundUndo[currentSoundSet], 20);
                    letter[i][sel2[i]] = 32;
                    sel2[i]--;
                    sel[i] = letter[i][sel2[i]];
                }
            }
            
            hstable[newPos[i]][0] = chr(letter[i][0]) + chr(letter[i][1]) + chr(letter[i][2]);
        }
    }
    
    if ((done[0] > 0 || newPos[0] > 9) && (done[1] > 0 || newPos[1] > 9))
        state++;
}
else if (state == 11)
{
    scrOpenCurrFile();
    scrSaveNotification(0);
    scrWriteString("HS 0 NAME", hstable[0][0]);
    scrWriteString("HS 1 NAME", hstable[1][0]);
    scrWriteString("HS 2 NAME", hstable[2][0]);
    scrWriteString("HS 3 NAME", hstable[3][0]);
    scrWriteString("HS 4 NAME", hstable[4][0]);
    scrWriteString("HS 5 NAME", hstable[5][0]);
    scrWriteString("HS 6 NAME", hstable[6][0]);
    scrWriteString("HS 7 NAME", hstable[7][0]);
    scrWriteString("HS 8 NAME", hstable[8][0]);
    scrWriteString("HS 9 NAME", hstable[9][0]);
    scrWriteReal("HS 0 SCORE", hstable[0][1]);
    scrWriteReal("HS 1 SCORE", hstable[1][1]);
    scrWriteReal("HS 2 SCORE", hstable[2][1]);
    scrWriteReal("HS 3 SCORE", hstable[3][1]);
    scrWriteReal("HS 4 SCORE", hstable[4][1]);
    scrWriteReal("HS 5 SCORE", hstable[5][1]);
    scrWriteReal("HS 6 SCORE", hstable[6][1]);
    scrWriteReal("HS 7 SCORE", hstable[7][1]);
    scrWriteReal("HS 8 SCORE", hstable[8][1]);
    scrWriteReal("HS 9 SCORE", hstable[9][1]);
    
    if (newPos[0] < 10)
        scrWriteStringManual(0, "HS NAME PREV P1", hstable[newPos[0]][0]);
    
    if (newPos[1] < 10)
        scrWriteStringManual(0, "HS NAME PREV P2", hstable[newPos[1]][0]);
    
    scrWriteRealManual(0, "highScoreRank" + string(global.currGameID), highScoreRank);
    scrCloseCurrFile();
    scrCheckForAch();
    state = 20;
}
else if (state == 20)
{
    scrGetInputMerged();
    
    if (fire2pressed)
        instance_destroy();
}

for (var i = 0; i < 2; i++)
{
    if (done[i] == 1)
    {
        if (tt[i]++ == 30)
        {
            tt[i] = 0;
            done[i] = 2;
        }
    }
}
