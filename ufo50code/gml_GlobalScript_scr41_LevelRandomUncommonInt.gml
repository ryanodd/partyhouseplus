function scr41_LevelRandomUncommonInt()
{
    var subLevelNum = scrIRandomRange(1, 27);
    var map = "";
    map += "                  ";
    map += "                  ";
    map += "                  ";
    map += "                  ";
    subLevelNumbers[subIndex] = 100 + subLevelNum;
    
    if (subLevelNum == 1)
    {
        subLevelWidth[subIndex] = 18;
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "            OOOO  ";
        map += "            OOOO  ";
        map += "                  ";
        map += "       R          ";
        map += "      ---         ";
        map += "                  ";
        map += "          7       ";
        map += "    -----------   ";
        map += "                  ";
        map += "                  ";
        map += "------         o  ";
        map += "          --------";
        map += "                  ";
        map += "o                 ";
    }
    
    if (subLevelNum == 2)
    {
        subLevelWidth[subIndex] = 18;
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "  OOOOOO          ";
        map += "  OOOOOO          ";
        map += "  OOOO            ";
        map += "  OOOO         Ro ";
        map += "            OOOOOO";
        map += "            OOOOOO";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "  o               ";
        map += "OOOO              ";
        map += "OOOO       7      ";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
    }
    
    if (subLevelNum == 3)
    {
        subLevelWidth[subIndex] = 18;
        map += "OOOOO          OOO";
        map += "OOOOO          OOO";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "         ?        ";
        map += "           ooR  ?o";
        map += "    OOOOOOOOOOOOOO";
        map += "  ?oOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
    }
    
    if (subLevelNum == 4)
    {
        subLevelWidth[subIndex] = 18;
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "          OOOO    ";
        map += "          OOOO    ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                 !";
        map += "                OO";
        map += " !   ?          OO";
        map += "OOOOOOOOOO      OO";
        map += "OOOOOOOOOO !!  ROO";
    }
    
    if (subLevelNum == 5)
    {
        subLevelWidth[subIndex] = 18;
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "         R        ";
        map += "        OO    OOOO";
        map += "    6  oOO  6 OOOO";
    }
    
    if (subLevelNum == 6)
    {
        subLevelWidth[subIndex] = 18;
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "   OO       OOOOOO";
        map += "   OO       OOOOOO";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "        3         ";
        map += "              6   ";
        map += "            OOOO  ";
        map += "    1      ROOOO  ";
        map += "   ooOOOOOOOOOOOOO";
        map += "   ooOOOOOOOOOOOOO";
    }
    
    if (subLevelNum == 7)
    {
        subLevelWidth[subIndex] = 18;
        map += "OOOOOOOOOO        ";
        map += "OOOOOOOOOO        ";
        map += "OOOOOOOO          ";
        map += "OOOOOOOO          ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "    6o            ";
        map += "  OOOOOO          ";
        map += "  OOOOOO          ";
        map += "OOOOOOOO       2  ";
        map += "OOOOOOOO    ------";
        map += "OOOOOOOO          ";
        map += "OOOOOOOOo 4     R ";
    }
    
    if (subLevelNum == 8)
    {
        subLevelWidth[subIndex] = 18;
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "  OOOOOOOOOOOOOOOO";
        map += "  OOOOOOOOOOOOOOOO";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += " 3          6  R  ";
        map += "            ----  ";
        map += "                  ";
        map += "---   1           ";
        map += "      OO          ";
        map += "4     OOoo    2 o ";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
    }
    
    if (subLevelNum == 9)
    {
        subLevelWidth[subIndex] = 18;
        map += "OOOOOO        OOOO";
        map += "OOOOOO        OOOO";
        map += "                OO";
        map += "                OO";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "           8      ";
        map += "                  ";
        map += "                  ";
        map += "        o         ";
        map += "     OOOOOO       ";
        map += "o ? oOOOOOOo   oo ";
    }
    
    if (subLevelNum == 10)
    {
        subLevelWidth[subIndex] = 18;
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOO          ";
        map += "OOOOOOOO          ";
        map += "  OOOO            ";
        map += "  OOOO            ";
        map += "         8        ";
        map += "                OO";
        map += "                OO";
        map += "               ROO";
        map += "         o   oooOO";
        map += "      OOOOOOOOOOOO";
        map += "      OOOOOOOOOOOO";
        map += "oo                ";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
    }
    
    if (subLevelNum == 11)
    {
        subLevelWidth[subIndex] = 18;
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "          OOOOOOOO";
        map += "          OOOOOOOO";
        map += "            OO    ";
        map += "            OO    ";
        map += "           5OO    ";
        map += "            OO    ";
        map += "    OO            ";
        map += "    OO            ";
        map += "    OO            ";
        map += "--  OO         Ro ";
        map += "    OO5       OOOO";
        map += "    OO       oOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
    }
    
    if (subLevelNum == 12)
    {
        subLevelWidth[subIndex] = 18;
        map += "OOOOOOOOOOOO      ";
        map += "OOOOOOOOOOOO      ";
        map += "  OOOOOO          ";
        map += "  OOOOOO          ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "              8   ";
        map += "                  ";
        map += "                  ";
        map += "     OO           ";
        map += "     OO5        o ";
        map += "OO   OO       OOOO";
        map += "OOo ROO     ooOOOO";
    }
    
    if (subLevelNum == 13)
    {
        subLevelWidth[subIndex] = 18;
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "              3   ";
        map += "                  ";
        map += " o  9   ooR       ";
        map += "OOOOOOOOOOOO      ";
        map += "OOOOOOOOOOOOo 4   ";
    }
    
    if (subLevelNum == 14)
    {
        subLevelWidth[subIndex] = 18;
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "      o     9  o o";
        map += "    OOOOOOOOOOOOOO";
        map += "  ooOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
    }
    
    if (subLevelNum == 15)
    {
        subLevelWidth[subIndex] = 18;
        map += "OO            OOOO";
        map += "OO            OOOO";
        map += "              OOOO";
        map += "              OOOO";
        map += "              OOOO";
        map += "              OOOO";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "          8       ";
        map += "                  ";
        map += "              OO  ";
        map += "     o      o!OO  ";
        map += "o   OOOOOOOOOOOO  ";
        map += "OO  OOOOOOOOOOOO5 ";
        map += "OO       R        ";
    }
    
    if (subLevelNum == 16)
    {
        subLevelWidth[subIndex] = 18;
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "      OO          ";
        map += "      OO          ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "   8             R";
        map += "                --";
        map += "            6     ";
        map += "            OO    ";
        map += " o     oo   OO    ";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
    }
    
    if (subLevelNum == 17)
    {
        subLevelWidth[subIndex] = 18;
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "            OOOOOO";
        map += "            OOOOOO";
        map += "            OOOOOO";
        map += "            OOOOOO";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "       ROO        ";
        map += "  1    oOO        ";
        map += "OOOOOOOOOO5       ";
        map += "OOOOOOOOOO        ";
        map += "                  ";
        map += "              oo  ";
    }
    
    if (subLevelNum == 18)
    {
        subLevelWidth[subIndex] = 18;
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOO  ";
        map += "OOOOOOOOOOOOOOOO  ";
        map += "    OOOOOOOOOO    ";
        map += "    OOOOOOOOOO    ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += " R                 ";
        map += "OO                ";
        map += "OOoo    9     o o ";
    }
    
    if (subLevelNum == 19)
    {
        subLevelWidth[subIndex] = 18;
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "  OO         OO   ";
        map += "  OO         OO   ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "     8            ";
        map += "                  ";
        map += "                  ";
        map += "            Ro    ";
        map += "          -----   ";
        map += "                  ";
        map += "  ----            ";
        map += "o               OO";
        map += "oo      o?    ooOO";
    }
    
    if (subLevelNum == 20)
    {
        subLevelWidth[subIndex] = 18;
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOO            ";
        map += "OOOOOO            ";
        map += "                  ";
        map += "          3       ";
        map += "                  ";
        map += "                  ";
        map += "          OO      ";
        map += "          OO5     ";
        map += "         5OO      ";
        map += "          OO    o";
        map += "          OOOOOOOO";
        map += "  6  oo   OOOOOOOO";
    }
    
    if (subLevelNum == 21)
    {
        subLevelWidth[subIndex] = 18;
        map += "      OOOOOOOOOOOO";
        map += "      OOOOOOOOOOOO";
        map += "          OOOO    ";
        map += "          OOOO    ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "      3           ";
        map += "                  ";
        map += "                  ";
        map += "             7  o ";
        map += " 2     ---------- ";
        map += "OOOOOO            ";
        map += "OOOOOO            ";
        map += "OOOO              ";
        map += "OOOOR   2   o   oo";
    }
    
    if (subLevelNum == 22)
    {
        subLevelWidth[subIndex] = 18;
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "            ------";
        map += "    1             ";
        map += "    OO            ";
        map += "   oOOR  oo   9 o ";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
    }
    
    if (subLevelNum == 23)
    {
        subLevelWidth[subIndex] = 18;
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "  OOOOOO          ";
        map += "  OOOOOO          ";
        map += "  OO              ";
        map += "  OO              ";
        map += "                  ";
        map += "            o   6 ";
        map += "           5OOOOOO";
        map += "oR 6   oo   OOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
    }
    
    if (subLevelNum == 24)
    {
        subLevelWidth[subIndex] = 18;
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "  8               ";
        map += "             R    ";
        map += "         3  ---   ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "  ----            ";
        map += "               2  ";
        map += "o         --------";
        map += "OOOOOOOO          ";
        map += "OOOOOOOOoo        ";
    }
    
    if (subLevelNum == 25)
    {
        subLevelWidth[subIndex] = 18;
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOvvvvOOOOOOOOOO";
        map += "OOOO    OOOOOOOOOO";
        map += "           vvvOO  ";
        map += "              OO  ";
        map += "              vv  ";
        map += "                  ";
        map += "                  ";
        map += "         R        ";
        map += "    OOOOOOOOOOOOOO";
        map += "    OOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
    }
    
    if (subLevelNum == 26)
    {
        subLevelWidth[subIndex] = 18;
        map += "OOOOOOOOOOOO      ";
        map += "OOOOOOOOOOOO      ";
        map += "OOOOOOOOOOOO   R  ";
        map += "OOOOOOOOOOOOOOOO  ";
        map += "OOOOOOOOOOOOOOOO  ";
        map += "OOOOOOOOOOOOOOOO  ";
        map += "            OOOO  ";
        map += "            OOOO  ";
        map += "            OOOO  ";
        map += "      6oo         ";
        map += "    OOOOOOOOOOOOOO";
        map += " 1 oOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
    }
    
    if (subLevelNum == 27)
    {
        subLevelWidth[subIndex] = 18;
        map += "OO   OOOOOOOOOOOOO";
        map += "OO   OOOOOOOOOOOOO";
        map += "       OOOOOOOOO  ";
        map += "       OOOOOOOOO  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "      ?  R        ";
        map += "   ---------      ";
        map += "                  ";
        map += "        ~~~~~~~~  ";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
    }
    
    return map;
}
