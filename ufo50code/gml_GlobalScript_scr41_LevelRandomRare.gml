function scr41_LevelRandomRare()
{
    var subLevelNum = scrIRandomRange(1, 26);
    subLevelNumbers[subIndex] = 1000 + subLevelNum;
    var map;
    
    if (subLevelNum == 0)
    {
        subLevelWidth[subIndex] = 18;
        map = "";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
    }
    
    if (subLevelNum == 0)
    {
        subLevelWidth[subIndex] = 36;
        map = "";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
    }
    
    if (subLevelNum == 1)
    {
        subLevelWidth[subIndex] = 36;
        map = "";
        map += "                                    ";
        map += "                                    ";
        map += "                              3     ";
        map += "                                    ";
        map += "                                    ";
        map += "                 R                  ";
        map += "                 OO                 ";
        map += "                 OO                 ";
        map += "                 OO                 ";
        map += "               1 OO                 ";
        map += "              OOOOOOOO              ";
        map += "              OOOOOOOO              ";
        map += "     M    OOOOOOOOOOOOOOOO5         ";
        map += "--------  OOOOOOOOOOOOOOOO  --------";
        map += "          OOOOOOOOOOOOOOOO          ";
        map += "       2  OOOOOOOOOOOOOOOO          ";
        map += "    OOOOOOOOOOOOOOOOOOOOOOOOOOOO    ";
        map += "  ooOOOOOOOOOOOOOOOOOOOOOOOOOOOOoo  ";
        map += "OOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOO";
    }
    
    if (subLevelNum == 2)
    {
        subLevelWidth[subIndex] = 36;
        map = "";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                         M          ";
        map += "                        OO   2  OOOO";
        map += "                        OOOOOOOOOOOO";
        map += "                       oOOOOOOOOOOOO";
        map += "                    OOOOOO      OOOO";
        map += "                  6 OOOOOO      OOOO";
        map += "                OOOOOOOOOO      OOOO";
        map += "    oo   o  6   OOOOOOOOOO   *  OOOO";
        map += "  OOOOOOOOOOOOOOOOOOOOOOOO  --  OOOO";
        map += "  OOOOOOOOOOOOOOOOOOOOOO        OOOO";
        map += "                                OOOO";
    }
    
    if (subLevelNum == 3)
    {
        subLevelWidth[subIndex] = 36;
        map = "";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "            OOOO        OOOO        ";
        map += "            OOOO        OOOO        ";
        map += "            OOOO        OOOO        ";
        map += "            OOOO        OOOO        ";
        map += "            OOOO        OOOO        ";
        map += "            OOOO        OOOO        ";
        map += "            OOOO        OOOO        ";
        map += "            OOOO        OOOO        ";
        map += "            OOOO        OOOO        ";
        map += "    --------OOOO        OOOO--------";
        map += "          OOOOOO        OOOOOO      ";
        map += "          OOOOOO        OOOOOO      ";
        map += "      OOOOOOOOOO        OOOOOOOO    ";
        map += " 4  ooOOOOOOOOOO        OOOOOOOOo 4M";
        map += "OOOOOOOOOOOOOOOOo       OOOOOOOOOO  ";
        map += "OOOOOOOOOOOOOOOOo*   o4oOOOOOOOOOO  ";
    }
    
    if (subLevelNum == 4)
    {
        subLevelWidth[subIndex] = 18;
        map = "";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += " 3                ";
        map += "                  ";
        map += "                  ";
        map += "          7       ";
        map += "      ----------  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "       oo         ";
        map += "    OOOOOOOOOO    ";
        map += "    OOOOOOOOOO    ";
        map += " M  OOOO    OO5   ";
        map += "--  OOOO    OO    ";
        map += "            OOOOOO";
        map += "     o     *OOOOOO";
    }
    
    if (subLevelNum == 5)
    {
        subLevelWidth[subIndex] = 36;
        map = "";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "              9oooM          o      ";
        map += "      OOOOOOOOOOOOOOOOOOOOOOOO      ";
        map += "     oOOOOOOOOOOOOOOOOOOOOOOOOo     ";
        map += "   OOOO                      OOOO   ";
        map += "   OOOO                   3  OOOO   ";
        map += "  OOOO                       OOOO   ";
        map += "  OOOO                       OOOO   ";
        map += "OOOOOO      2    6     R       OOOO ";
        map += "OOOOOO  -------------------    OOOO ";
        map += "                                    ";
        map += "                                    ";
    }
    
    if (subLevelNum == 6)
    {
        subLevelWidth[subIndex] = 18;
        map = "";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "    3             ";
        map += "                  ";
        map += "              3   ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "        R         ";
        map += "  OOOOOOOOOOOOOO  ";
        map += " MOOOOOOOOOOOOOO  ";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "                  ";
        map += "                  ";
        map += "       6 o    6   ";
    }
    
    if (subLevelNum == 7)
    {
        subLevelWidth[subIndex] = 18;
        map = "";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "          R       ";
        map += "       OOOO       ";
        map += "      5OOOO       ";
        map += "       OOOO5      ";
        map += " ----  OOOO   ----";
        map += "       OOOO       ";
        map += "      5OOOO--     ";
        map += "       OOOO5      ";
        map += "oM    oOOOO   oo  ";
    }
    
    if (subLevelNum == 8)
    {
        subLevelWidth[subIndex] = 18;
        map = "";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "     7            ";
        map += "   ----------     ";
        map += "                  ";
        map += "            7     ";
        map += "          ------  ";
        map += "                  ";
        map += "  oo            M ";
        map += "OOOO          OOOO";
        map += "OOOO----------OOOO";
        map += "OOOO          OOOO";
        map += "OOOO     *    OOOO";
    }
    
    if (subLevelNum == 9)
    {
        subLevelWidth[subIndex] = 18;
        map = "";
        map += "                  ";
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
        map += "                  ";
        map += "     1            ";
        map += "    OO      OOOO  ";
        map += "  MoOO      OOOO  ";
        map += "OOOOOO------OOOOOO";
        map += "OOOOOO      OOOOOO";
        map += "OOOOOO      OOOOOO";
        map += "OOOOOO    * OOOOOO";
    }
    
    if (subLevelNum == 10)
    {
        subLevelWidth[subIndex] = 36;
        map = "";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                 M  ";
        map += "      OO    7         7    7    OO  ";
        map += "     ROO------------------------OO  ";
        map += "    OOOO                        OO  ";
        map += "    OOOO                        OO  ";
        map += "  OOOOOO                        OOOO";
        map += "  OOOOOO                        OOOO";
        map += "OOOOOOOOo                       OOOO";
        map += "OOOOOOOOo      2  o  1      2 ooOOOO";
    }
    
    if (subLevelNum == 11)
    {
        subLevelWidth[subIndex] = 36;
        map = "";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "      *          9                  ";
        map += "     ooo   o           oo           ";
        map += "    ------------------------        ";
        map += "                                    ";
        map += "                                2   ";
        map += "      3                   ----------";
        map += "                                    ";
        map += "                            5o      ";
        map += "            ------------------      ";
        map += "                                    ";
        map += "         1                          ";
        map += "  ------------                      ";
        map += "                                    ";
        map += "                                    ";
        map += "                  ----------------  ";
        map += "                                  ? ";
        map += "M    o      6 o                   oo";
    }
    
    if (subLevelNum == 12)
    {
        subLevelWidth[subIndex] = 18;
        map = "";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "        3         ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += " M            ooR ";
        map += "OOOO   OO   OOOOOO";
        map += "OOOO   OO   OOOOOO";
        map += "OOOO   OO   OOOOOO";
        map += "OOOO 6 OO 6 OOOOOO";
    }
    
    if (subLevelNum == 13)
    {
        subLevelWidth[subIndex] = 36;
        map = "";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "    R                               ";
        map += "  OOOO          OOOO            ?   ";
        map += "  OOOO          OOOO M       ooo   o";
        map += "OOOOOO          OOOOOOOOOOOOOOOOOOOO";
        map += "OOOOOO     --   OOOOOOOOOOOOOOOOOOOO";
        map += "OOOOOO          OOOOOOOOOOOOOOOOOOOO";
        map += "OOOOOO1      1 oOOOOOOOOOOOOOOOOOOOO";
    }
    
    if (subLevelNum == 14)
    {
        subLevelWidth[subIndex] = 18;
        map = "";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "             R    ";
        map += "            --    ";
        map += "                  ";
        map += "--                ";
        map += "                --";
        map += "        --        ";
        map += "    --            ";
        map += "                  ";
        map += "       M          ";
    }
    
    if (subLevelNum == 15)
    {
        subLevelWidth[subIndex] = 36;
        map = "";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                         ~~~~       ";
        map += "    ~~~~~~~~             OOOO       ";
        map += "   oOOOOOOOO             OOOO       ";
        map += "  OOOOOOOOOO             OOOO       ";
        map += "  OO                     OOOO       ";
        map += "  OO                           oo   ";
        map += "  OO~~    *                    OO   ";
        map += "  OOOO   --                    OO   ";
        map += "  OOOO~~~~~~~~~~~~~~~~~~~~~~~~~  M  ";
    }
    
    if (subLevelNum == 16)
    {
        subLevelWidth[subIndex] = 18;
        map = "";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "     *            ";
        map += "   ----           ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "             ?    ";
        map += "                  ";
        map += "           ----   ";
        map += "  OOOO            ";
        map += " oOOOOoo       M  ";
    }
    
    if (subLevelNum == 17)
    {
        subLevelWidth[subIndex] = 18;
        map = "";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "          oo      ";
        map += "      OOOOOOOO    ";
        map += "     5OOOOOOOO  6 ";
        map += "    OOOO    OOOOOO";
        map += "oM  OOOO   *OOOOOO";
    }
    
    if (subLevelNum == 18)
    {
        subLevelWidth[subIndex] = 18;
        map = "";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "     ?            ";
        map += "                  ";
        map += "  OOOOOOOO        ";
        map += "  OOOOOOOOM       ";
        map += "OOOOOO  OOOO    ? ";
        map += "OOOOOO* OOOOooo   ";
        map += "OOOOOOOOOOOOOOOOOO";
        map += "OOOOOOOOOOOOOOOOOO";
    }
    
    if (subLevelNum == 19)
    {
        subLevelWidth[subIndex] = 18;
        map = "";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "         3        ";
        map += "                  ";
        map += "              3   ";
        map += "    3             ";
        map += "                  ";
        map += "         3        ";
        map += "  3               ";
        map += "             3    ";
        map += "      3           ";
        map += "                  ";
        map += " 3             3  ";
        map += "  OO              ";
        map += "  OO         M    ";
        map += "  OO      OOOO    ";
        map += " oOOo  R oOOOO  oo";
    }
    
    if (subLevelNum == 20)
    {
        subLevelWidth[subIndex] = 36;
        map = "";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                 *                  ";
        map += "                ooo                 ";
        map += "        --------------------        ";
        map += "                                    ";
        map += "                                    ";
        map += "      ------------------------      ";
        map += "                                    ";
        map += "          2                         ";
        map += "    ----------------------------    ";
        map += "                                    ";
        map += "                                    ";
        map += "  --------------------------------  ";
        map += "                              ?     ";
        map += "                                   M";
        map += "------------------------------------";
        map += "                                    ";
        map += "                                    ";
    }
    
    if (subLevelNum == 21)
    {
        subLevelWidth[subIndex] = 36;
        map = "";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                          R         ";
        map += "  --------------------------------  ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += " M                                  ";
        map += " oo     1  o 2      9   o   o  1  o ";
    }
    
    if (subLevelNum == 22)
    {
        subLevelWidth[subIndex] = 18;
        map = "";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "       8          ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "  o!          oo  ";
        map += "4Rooo!   o  o!ooMo";
    }
    
    if (subLevelNum == 23)
    {
        subLevelWidth[subIndex] = 18;
        map = "";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "             R    ";
        map += "  ?      ?  OO    ";
        map += "            OO  ? ";
        map += "  OO    OOOOOO    ";
        map += " oOOo  oOOOOOOM oo";
    }
    
    if (subLevelNum == 24)
    {
        subLevelWidth[subIndex] = 18;
        map = "";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "                  ";
        map += "         o        ";
        map += "        OO        ";
        map += "        OO        ";
        map += "        OO        ";
        map += "       ROO5       ";
        map += "      OOOO        ";
        map += "     5OOOO   M    ";
        map += "  OOOOOOOOOOOO    ";
        map += " 5OOOOOOOOOOOO    ";
        map += "  OOOOOOOOOOOO5   ";
        map += "  OOOOOOOOOOOO   o";
    }
    
    if (subLevelNum == 25)
    {
        subLevelWidth[subIndex] = 36;
        map = "";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "         oo           2     o       ";
        map += "  OOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOO  ";
        map += "  OOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOO  ";
        map += "  OOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOO  ";
        map += "  OOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOO  ";
        map += "  OOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOO  ";
        map += "  OOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOO  ";
        map += "   v vv v vv v v vvv vv vv    OOOO  ";
        map += "                              OOOO  ";
        map += "                              OOOO  ";
        map += "                              OOOO  ";
        map += "                              OOOO  ";
        map += "                            * OOOO  ";
        map += "                            OOOOOO  ";
        map += "M                           OOOOOO  ";
    }
    
    if (subLevelNum == 26)
    {
        subLevelWidth[subIndex] = 36;
        map = "";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "                                    ";
        map += "     M                     R        ";
    }
    
    if (scrChoose(1, 2) == 1)
    {
        var oldMap = map;
        map = "";
        
        for (var l = 0; l < 20; l++)
        {
            for (var c = subLevelWidth[subIndex]; c >= 1; c--)
                map += string_char_at(oldMap, (subLevelWidth[subIndex] * l) + c);
        }
    }
    
    return map;
}
