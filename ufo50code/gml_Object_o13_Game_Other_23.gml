with (o13_StructLevel)
    instance_destroy();

currLevel = scr13_CreateLevel(0);
currLevel.moneyGoal = 10;
currLevel.bulletAmount = 2;

if (NUM_MIDDLE_CARS == 3)
    currLevel.bulletAmount = 1;

currLevel.previewY = 152;
var carID = scrIRandomRange(0, 7);
var trainLayout = "";

if (carID == 0)
{
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "     ?R y    RR                                 ";
    trainLayout += "T@================0T                            ";
    trainLayout += "H                 |H                            ";
    trainLayout += "H                 |H                            ";
    trainLayout += "H          z      |H                            ";
    trainLayout += "L  00      0T0    @L                            ";
    trainLayout += "H      R    H      H                            ";
    trainLayout += "H     ----  H      H                            ";
    trainLayout += "H  x        H  R   H                            ";
    trainLayout += "0==================0--E                         ";
    trainLayout += " 8            8                                 ";
    trainLayout += "                                                ";
}

if (carID == 1)
{
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "        R   z                                   ";
    trainLayout += "      0=======0                                 ";
    trainLayout += "      |       |                                 ";
    trainLayout += "   0P@@       @=@P===@                          ";
    trainLayout += "   |H     ?      H                              ";
    trainLayout += "   |H   ----     H                              ";
    trainLayout += "   |H            H y                            ";
    trainLayout += "   @----         ----T                          ";
    trainLayout += "                     H                          ";
    trainLayout += "      RR             H                          ";
    trainLayout += " x    BB             H                          ";
    trainLayout += "--0==================@--E                       ";
    trainLayout += "   8            8                               ";
    trainLayout += "                                                ";
}

if (carID == 2)
{
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "    x   RR                                      ";
    trainLayout += "T0================0                             ";
    trainLayout += "H|                |                             ";
    trainLayout += "H|                |                             ";
    trainLayout += "H|             R  |                             ";
    trainLayout += "L|?           --  @  E                          ";
    trainLayout += "H@--   y                                        ";
    trainLayout += "H    0~~~~~0                                    ";
    trainLayout += "H             zR                                ";
    trainLayout += "0=================0--                           ";
    trainLayout += " 8            8                                 ";
    trainLayout += "                                                ";
}

if (carID == 3)
{
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "           x                                    ";
    trainLayout += "0==================@                            ";
    trainLayout += "|                                               ";
    trainLayout += "|                                               ";
    trainLayout += "|R                                              ";
    trainLayout += "|Ry  R          R?                              ";
    trainLayout += "0~~~~~0    0~~T~~~~0                            ";
    trainLayout += "|     |       H                                 ";
    trainLayout += "|BBBBB|       H                                 ";
    trainLayout += "|BBBBB|     z H                                 ";
    trainLayout += "0=====@============@--E                         ";
    trainLayout += " 8            8                                 ";
    trainLayout += "                                                ";
}

if (carID == 4)
{
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "       y                                        ";
    trainLayout += " 0==============P0                              ";
    trainLayout += " |              H|                              ";
    trainLayout += " |              H|                              ";
    trainLayout += " |   x          H|                              ";
    trainLayout += " |  --       T~~~@--                            ";
    trainLayout += " |           H                                  ";
    trainLayout += " |       RR  H                                  ";
    trainLayout += " |?      BR  H z                                ";
    trainLayout += " 0===============@--E                           ";
    trainLayout += "  8         8                                   ";
    trainLayout += "                                                ";
}

if (carID == 5)
{
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "      x  RR                                     ";
    trainLayout += "   R0=============@                             ";
    trainLayout += "T0==@                                           ";
    trainLayout += "H|                                              ";
    trainLayout += "H|                                              ";
    trainLayout += "H|        z    ?R                               ";
    trainLayout += "L@       ----T----0--                           ";
    trainLayout += "H            H                                  ";
    trainLayout += "H            H   R                              ";
    trainLayout += "H    RRRy    H   B                              ";
    trainLayout += "0=================@--E                          ";
    trainLayout += " 8           8                                  ";
    trainLayout += "                                                ";
}

if (carID == 6)
{
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "      RR                                        ";
    trainLayout += "      BBBx                                      ";
    trainLayout += "0==P=============P=0                            ";
    trainLayout += "|  H             H |                            ";
    trainLayout += "|  H             H |                            ";
    trainLayout += "|y H             HR|                            ";
    trainLayout += "0~~~0     0~~~~T~~~@                            ";
    trainLayout += "|              H                                ";
    trainLayout += "|?             H                                ";
    trainLayout += "|R         z   H  R                             ";
    trainLayout += "0==================@--E                         ";
    trainLayout += "  8              8                              ";
    trainLayout += "                                                ";
}

if (carID == 7)
{
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "   ?        x                                   ";
    trainLayout += "0=======P=========0T                            ";
    trainLayout += "|       H         |H                            ";
    trainLayout += "|       H         |H                            ";
    trainLayout += "|       H  y      |H                            ";
    trainLayout += "|     --------    @L                            ";
    trainLayout += "|                  H                            ";
    trainLayout += "|RRR               H                            ";
    trainLayout += "|BBB       z       H                            ";
    trainLayout += "0==================0--E                         ";
    trainLayout += " 8            8                                 ";
    trainLayout += "                                                ";
}

currLevel.map[0] = trainLayout;
usedIDs = false;

for (var i = 1; i <= NUM_MIDDLE_CARS; i++)
{
    var redundant;
    
    do
    {
        redundant = false;
        carID = scrIRandomRange(0, 23);
        
        if (is_array(usedIDs))
        {
            var j = i - 1;
            
            while (j >= 1)
            {
                if (carID == usedIDs[j])
                    redundant = true;
                
                j--;
            }
        }
    }
    until (!redundant);
    
    trainLayout = "";
    
    if (carID == 0)
    {
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "            $RR                                 ";
        trainLayout += "     RR  0======0                               ";
        trainLayout += " 0=======@      @=0                             ";
        trainLayout += " |                |                             ";
        trainLayout += " |                |                             ";
        trainLayout += " |               R|                             ";
        trainLayout += " @     $         0@                             ";
        trainLayout += "       0?                                       ";
        trainLayout += "       0~~~0  --                                ";
        trainLayout += "   R                                            ";
        trainLayout += "0=================@--E                          ";
        trainLayout += " 8            8                                 ";
        trainLayout += "                                                ";
    }
    
    if (carID == 1)
    {
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "           R                                    ";
        trainLayout += "  R0============0$                              ";
        trainLayout += "T0=@            @=0T                            ";
        trainLayout += "H|                |H                            ";
        trainLayout += "H|                |H                            ";
        trainLayout += "H|     $          |H                            ";
        trainLayout += "L@    --          @L                            ";
        trainLayout += "H          ?       H                            ";
        trainLayout += "H   --    --       H                            ";
        trainLayout += "H            RRR   H                            ";
        trainLayout += "0==================0--E                         ";
        trainLayout += " 8            8                                 ";
        trainLayout += "                                                ";
    }
    
    if (carID == 2)
    {
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "     RRR$    R                                  ";
        trainLayout += " @================0T                            ";
        trainLayout += "                  |H                            ";
        trainLayout += "                  |H                            ";
        trainLayout += "   R              |H                            ";
        trainLayout += "T0--              @L                            ";
        trainLayout += "H       BBB        H                            ";
        trainLayout += "H      BBBBRB      H                            ";
        trainLayout += "H    BB?BBBBBB $   H                            ";
        trainLayout += "0==================0--E                         ";
        trainLayout += " 8            8                                 ";
        trainLayout += "                                                ";
    }
    
    if (carID == 3)
    {
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "        $R    R                                 ";
        trainLayout += "    R0==========0                               ";
        trainLayout += "T0===@          @=0T                            ";
        trainLayout += "H|                |H                            ";
        trainLayout += "H|                |H                            ";
        trainLayout += "H|  ?      $      |H                            ";
        trainLayout += "L|  --T------   R @L                            ";
        trainLayout += "H@    H        --  H                            ";
        trainLayout += "H   V H   R        H                            ";
        trainLayout += "H     H  RRR       H                            ";
        trainLayout += "0==================0--E                         ";
        trainLayout += " 8            8                                 ";
        trainLayout += "                                                ";
    }
    
    if (carID == 4)
    {
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "          $                                     ";
        trainLayout += "0================0                              ";
        trainLayout += "|                |                              ";
        trainLayout += "|                |                              ";
        trainLayout += "|                |                              ";
        trainLayout += "|?     V         |                              ";
        trainLayout += "|R            RR$|                              ";
        trainLayout += "@--P--------P----@--                            ";
        trainLayout += "   H        H                                   ";
        trainLayout += "   H        H                                   ";
        trainLayout += "   H   RR   H                                   ";
        trainLayout += "0================@--E                           ";
        trainLayout += " 8          8                                   ";
        trainLayout += "                                                ";
    }
    
    if (carID == 5)
    {
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "            $@==@   V                           ";
        trainLayout += "     @=======0  |                               ";
        trainLayout += "0==P=0          0========0T                     ";
        trainLayout += "|  H                     |H                     ";
        trainLayout += "|  H                     |H                     ";
        trainLayout += "|  H      0~~~~~~0      $|H                     ";
        trainLayout += "@----P----0      |    T0~@L                     ";
        trainLayout += "     H           |    H   H                     ";
        trainLayout += "     H       B?BB|    H   H                     ";
        trainLayout += "     H       BBBR|    H   H B                   ";
        trainLayout += "@================@========0--E                  ";
        trainLayout += " 8          8         8                         ";
        trainLayout += "                                                ";
    }
    
    if (carID == 6)
    {
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "         R                                      ";
        trainLayout += "    R0=====0$                                   ";
        trainLayout += "T0===@     @=======@                            ";
        trainLayout += "H|                                              ";
        trainLayout += "H|                                              ";
        trainLayout += "H|                                              ";
        trainLayout += "L@        --------0T--                          ";
        trainLayout += "H                 |H                            ";
        trainLayout += "H       V         |H                            ";
        trainLayout += "H   R?       RR  $|H                            ";
        trainLayout += "0=================0@--E                         ";
        trainLayout += " 8            8                                 ";
        trainLayout += "                                                ";
    }
    
    if (carID == 7)
    {
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "0===================0                           ";
        trainLayout += "| CRCRCCC?RR$CRCCCC |                           ";
        trainLayout += "0~~~~~~~~~~~~~~~~~~~0                           ";
        trainLayout += "|                   |                           ";
        trainLayout += "|                   |                           ";
        trainLayout += "|                  $|                           ";
        trainLayout += "@              0~~T~@--                         ";
        trainLayout += "                  H                             ";
        trainLayout += "    RR     V      H                             ";
        trainLayout += "    BB            H                             ";
        trainLayout += "@===================0--E                        ";
        trainLayout += " 8             8                                ";
        trainLayout += "                                                ";
    }
    
    if (carID == 8)
    {
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "       RR$     R                                ";
        trainLayout += "T0===========P===0                              ";
        trainLayout += "H|           H   |                              ";
        trainLayout += "H|           H  ?|                              ";
        trainLayout += "H|$          H  R|                              ";
        trainLayout += "L@--         ----@                              ";
        trainLayout += "H                                               ";
        trainLayout += "H    RB  V                                      ";
        trainLayout += "H    BB     R                                   ";
        trainLayout += "0================@--E                           ";
        trainLayout += " 8          8                                   ";
        trainLayout += "                                                ";
    }
    
    if (carID == 9)
    {
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "     0====0$     R                              ";
        trainLayout += "T0===@    @==P======0                           ";
        trainLayout += "H|           H      |                           ";
        trainLayout += "H|      V    H      |                           ";
        trainLayout += "H|R          H     ?|                           ";
        trainLayout += "L@--T------------T--@                           ";
        trainLayout += "H   H            H                              ";
        trainLayout += "H   H      R     H                              ";
        trainLayout += "H   H      R$    H                              ";
        trainLayout += "0===================@--E                        ";
        trainLayout += " 8            8                                 ";
        trainLayout += "                                                ";
    }
    
    if (carID == 10)
    {
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "    R   R$                                      ";
        trainLayout += "0P=============P=0                              ";
        trainLayout += "|H             H |                              ";
        trainLayout += "|H             H |                              ";
        trainLayout += "|H         R   H?|                              ";
        trainLayout += "@~~0       0T~~~~@                              ";
        trainLayout += "            H                                   ";
        trainLayout += "     RR     H  $B                               ";
        trainLayout += "     BB     H  BB                               ";
        trainLayout += "@================@--E                           ";
        trainLayout += "  8         8                                   ";
        trainLayout += "                                                ";
    }
    
    if (carID == 11)
    {
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "          $                                     ";
        trainLayout += "0===============0                               ";
        trainLayout += "|               |                               ";
        trainLayout += "|      ?        |                               ";
        trainLayout += "|    ------     @                               ";
        trainLayout += "|                                               ";
        trainLayout += "|R            R                                 ";
        trainLayout += "@~P~~~~~~~~P~~~~0                               ";
        trainLayout += "  H        H                                    ";
        trainLayout += "  H   R    H   V                                ";
        trainLayout += "  H   B$   H                                    ";
        trainLayout += "@===============@--E                            ";
        trainLayout += " 8         8                                    ";
        trainLayout += "                                                ";
    }
    
    if (carID == 12)
    {
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "      $                                         ";
        trainLayout += "0=================0                             ";
        trainLayout += "|                 |                             ";
        trainLayout += "|                 |                             ";
        trainLayout += "@                 |                             ";
        trainLayout += "   V             $|                             ";
        trainLayout += "                RR|                             ";
        trainLayout += "0----P--       0~~@--                           ";
        trainLayout += "     H                                          ";
        trainLayout += "  ?  H  RR                                      ";
        trainLayout += "  R  H  RB                                      ";
        trainLayout += "@=================@--E                          ";
        trainLayout += " 8           8                                  ";
        trainLayout += "                                                ";
    }
    
    if (carID == 13)
    {
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "        RR$                                     ";
        trainLayout += "0=================0--                           ";
        trainLayout += "|                 |                             ";
        trainLayout += "|             V   |                             ";
        trainLayout += "|                ?|                             ";
        trainLayout += "@           0~~~T~@                             ";
        trainLayout += "                H                               ";
        trainLayout += "    RR$       R H                               ";
        trainLayout += "    BBR       B H                               ";
        trainLayout += "@=================@--E                          ";
        trainLayout += "  8          8                                  ";
        trainLayout += "                                                ";
    }
    
    if (carID == 14)
    {
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "       $RR                                      ";
        trainLayout += "0================@--                            ";
        trainLayout += "|                                               ";
        trainLayout += "|                                               ";
        trainLayout += "|?             $R                               ";
        trainLayout += "@~~0         0~~~0                              ";
        trainLayout += "        00                                      ";
        trainLayout += "        00       V                              ";
        trainLayout += "       B00R                                     ";
        trainLayout += "@================@--E                           ";
        trainLayout += " 8          8                                   ";
        trainLayout += "                                                ";
    }
    
    if (carID == 15)
    {
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "           $RR                                  ";
        trainLayout += "0=====P==========@                              ";
        trainLayout += "|     H          |                              ";
        trainLayout += "|     H          |                              ";
        trainLayout += "|R    H        ?R|                              ";
        trainLayout += "@~~~T~~0   0~~~~~0                              ";
        trainLayout += "    H                                           ";
        trainLayout += "    H    V                                      ";
        trainLayout += "    H          $                                ";
        trainLayout += "@================@--E                           ";
        trainLayout += " 8          8                                   ";
        trainLayout += "                                                ";
    }
    
    if (carID == 16)
    {
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "  RRR                                           ";
        trainLayout += "  BBR          $R                               ";
        trainLayout += "0=============P===@                             ";
        trainLayout += "|             H   |                             ";
        trainLayout += "|             H   |                             ";
        trainLayout += "|R      R     H  ?|                             ";
        trainLayout += "@~~~~T~~~~~~~~~~~~0                             ";
        trainLayout += " B   H                                          ";
        trainLayout += " B   H       V                                  ";
        trainLayout += " B   H   R$                                     ";
        trainLayout += "@=================@--E                          ";
        trainLayout += " 8          8                                   ";
        trainLayout += "                                                ";
    }
    
    if (carID == 17)
    {
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "               $                                ";
        trainLayout += "       RR0==========@                           ";
        trainLayout += "T0=======@          |                           ";
        trainLayout += "H|                  |                           ";
        trainLayout += "H|BB               R|                           ";
        trainLayout += "H|?B             0~~0                           ";
        trainLayout += "L@~~~~~~~T~0                                    ";
        trainLayout += "H        H                                      ";
        trainLayout += "H        H   0~~0                               ";
        trainLayout += "H  R$    H                                      ";
        trainLayout += "0===================@--E                        ";
        trainLayout += "  8            8                                ";
        trainLayout += "                                                ";
    }
    
    if (carID == 18)
    {
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "   R                                            ";
        trainLayout += "   R?        RR                                 ";
        trainLayout += "0=================P=0                           ";
        trainLayout += "|                 H |                           ";
        trainLayout += "|   V             H |                           ";
        trainLayout += "|$                HR|                           ";
        trainLayout += "@~~~~~~~T~~0   0~~~~@                           ";
        trainLayout += "        H                                       ";
        trainLayout += "        H                                       ";
        trainLayout += "   RR   H         R                             ";
        trainLayout += "   BB   00       $R                             ";
        trainLayout += "@=======@@==========@--E                        ";
        trainLayout += " 8            8                                 ";
        trainLayout += "                                                ";
    }
    
    if (carID == 19)
    {
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "    RR                                          ";
        trainLayout += "@====0$         R                               ";
        trainLayout += "|    @=============T0                           ";
        trainLayout += "|                  H|                           ";
        trainLayout += "|                  H|                           ";
        trainLayout += "|$                 H|                           ";
        trainLayout += "0~0                L|                           ";
        trainLayout += "       R           H|                           ";
        trainLayout += "      0~~~0  V     H|                           ";
        trainLayout += "                ?  H|                           ";
        trainLayout += "@===================0--E                        ";
        trainLayout += " 8             8                                ";
        trainLayout += "                                                ";
    }
    
    if (carID == 20)
    {
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "      RR$          R                            ";
        trainLayout += "  0=============P=====0                         ";
        trainLayout += "T@@             H     @@T                       ";
        trainLayout += "H|  ------      H      |H                       ";
        trainLayout += "H|              H      |H                       ";
        trainLayout += "H|R            R0~0    |H                       ";
        trainLayout += "L0~~~~~T~~~0~~~~0      0L                       ";
        trainLayout += "H      H   |            H                       ";
        trainLayout += "H      H   |    V       H                       ";
        trainLayout += "H R    H  $|R?          H                       ";
        trainLayout += "0==========@============0--E                    ";
        trainLayout += " 8       8         8                            ";
        trainLayout += "                                                ";
    }
    
    if (carID == 21)
    {
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "   RR           RR$                             ";
        trainLayout += " 0============P======0                          ";
        trainLayout += "T|            H      |                          ";
        trainLayout += "H|            H  V   |                          ";
        trainLayout += "H|?R          H     R|                          ";
        trainLayout += "H|RR        0~~~~~~~~@                          ";
        trainLayout += "L@~~~~~~T~~~0                                   ";
        trainLayout += "H       H                                       ";
        trainLayout += "H       H        RR                             ";
        trainLayout += "H   R   H       $BB                             ";
        trainLayout += "@====================@--E                       ";
        trainLayout += "  8             8                               ";
        trainLayout += "                                                ";
    }
    
    if (carID == 22)
    {
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "     RR     V                                   ";
        trainLayout += "    $BB                                         ";
        trainLayout += "T0==================0T                          ";
        trainLayout += "H|                  |H                          ";
        trainLayout += "H|              V   |H                          ";
        trainLayout += "H|  R$             ?|H                          ";
        trainLayout += "L@  0~~T0      0~~~~@L                          ";
        trainLayout += "H      H             H                          ";
        trainLayout += "H      H   RB        H                          ";
        trainLayout += "H      H   RB        H                          ";
        trainLayout += "0====================0--E                       ";
        trainLayout += "  8            8                                ";
        trainLayout += "                                                ";
    }
    
    if (carID == 23)
    {
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "                                                ";
        trainLayout += "     RR                                         ";
        trainLayout += "     BB$                                        ";
        trainLayout += "0==P=====@======P==0--                          ";
        trainLayout += "|  H     |      H  |                            ";
        trainLayout += "|  H     |      H  |                            ";
        trainLayout += "|R H    ?|      H  |                            ";
        trainLayout += "@~~~~~T~~0~~T~~~~~~@--                          ";
        trainLayout += "      H     H                                   ";
        trainLayout += "      H     H                                   ";
        trainLayout += " RR   H     H   $RR                             ";
        trainLayout += "@==================@--E                         ";
        trainLayout += " 8            8                                 ";
        trainLayout += "                                                ";
    }
    
    usedIDs[i] = carID;
    currLevel.map[i] = trainLayout;
}

carID = scrIRandomRange(0, 8);
trainLayout = "";

if (carID == 0)
{
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "   wR          00.00                            ";
    trainLayout += " 0====0         | |                             ";
    trainLayout += " |    |?  0.0  R| |                             ";
    trainLayout += " |    @===@ @===@ |                             ";
    trainLayout += " |                |                             ";
    trainLayout += " @                |                             ";
    trainLayout += "          --      |                             ";
    trainLayout += "               $  |0                            ";
    trainLayout += "    w        M RR |00                           ";
    trainLayout += "0=================0000E                         ";
    trainLayout += " 8           8                                  ";
    trainLayout += "                                                ";
}

if (carID == 1)
{
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                00.00                           ";
    trainLayout += " 0====0          | |                            ";
    trainLayout += " |    |      Rw  | |                            ";
    trainLayout += " |    @==P@======@ |                            ";
    trainLayout += " |       H|        |                            ";
    trainLayout += " |?      H|        |                            ";
    trainLayout += " @--     H|        |                            ";
    trainLayout += "         0000      |                            ";
    trainLayout += "     R         M   |0                           ";
    trainLayout += "   wRR        RR$  |00                          ";
    trainLayout += "0==================0000E                        ";
    trainLayout += " 8           8                                  ";
    trainLayout += "                                                ";
}

if (carID == 2)
{
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "              00000                             ";
    trainLayout += "       00      000                              ";
    trainLayout += "      w00      000                              ";
    trainLayout += "  0=====================0                       ";
    trainLayout += "  |                     |                       ";
    trainLayout += "  |                     |                       ";
    trainLayout += "  |            M  R$    |                       ";
    trainLayout += "  |       0~~~~~~~~~~~~P0                       ";
    trainLayout += "  |?R                  H|                       ";
    trainLayout += "--@----P               H|                       ";
    trainLayout += "       H               H|                       ";
    trainLayout += "       H    R          000                      ";
    trainLayout += "       H   RR   w      0000                     ";
    trainLayout += "--@====================00000E                   ";
    trainLayout += "   8               8                            ";
    trainLayout += "                                                ";
}

if (carID == 3)
{
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "             @=====@                            ";
    trainLayout += "    w        |     |                            ";
    trainLayout += "  @=======@  |    $|                            ";
    trainLayout += " 00       0==0--T--0                            ";
    trainLayout += " |              H  |                            ";
    trainLayout += " |              H R|                            ";
    trainLayout += " |R       w     H ?|                            ";
    trainLayout += " @--P--------------0                            ";
    trainLayout += "    H              |                            ";
    trainLayout += "    H              |0                           ";
    trainLayout += "    H     RRR    M |00                          ";
    trainLayout += "0==================0000E                        ";
    trainLayout += " 8           8                                  ";
    trainLayout += "                                                ";
}

if (carID == 4)
{
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                 00.00                          ";
    trainLayout += "    RR   w        | |                           ";
    trainLayout += "@P================@ |                           ";
    trainLayout += "|H                | |                           ";
    trainLayout += "|H                | |                           ";
    trainLayout += "|H     MR         | |                           ";
    trainLayout += "0~~~~T~~~0       $| |                           ";
    trainLayout += "     H   |?      R| |                           ";
    trainLayout += "     H   0~~~~~~~~0 |0                          ";
    trainLayout += " R   H w            |00                         ";
    trainLayout += "@===================0000E                       ";
    trainLayout += " 8           8                                  ";
    trainLayout += "                                                ";
}

if (carID == 5)
{
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                  00000                         ";
    trainLayout += "  0@               000                          ";
    trainLayout += "  00            w $000                          ";
    trainLayout += "  00=========P=======0                          ";
    trainLayout += "  |          H       |                          ";
    trainLayout += "  |          H       |                          ";
    trainLayout += "  |?R      R H  w    |                          ";
    trainLayout += "--@----T----------T--@===00                     ";
    trainLayout += "       H          H      00                     ";
    trainLayout += "       H          H      000                    ";
    trainLayout += "       H    RR    H  M  R0000                   ";
    trainLayout += "--@======================00000E                 ";
    trainLayout += "   8               8                            ";
    trainLayout += "                                                ";
}

if (carID == 6)
{
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "      w      ?00                                ";
    trainLayout += "0=============@@==0                             ";
    trainLayout += "|                 |                             ";
    trainLayout += "|                 |                             ";
    trainLayout += "|            w  RR|                             ";
    trainLayout += "@           0~~~~~0                             ";
    trainLayout += "                  |                             ";
    trainLayout += "    R            $|0                            ";
    trainLayout += "    B          M R|00                           ";
    trainLayout += "@=================0000E                         ";
    trainLayout += " 8           8                                  ";
    trainLayout += "                                                ";
}

if (carID == 7)
{
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "           00                                   ";
    trainLayout += "           00                                   ";
    trainLayout += "    w $    00                                   ";
    trainLayout += "0P========P====@                                ";
    trainLayout += "|H        H    |                                ";
    trainLayout += "|H        H   R|                                ";
    trainLayout += "|H        H  wR|                                ";
    trainLayout += "@~~0    0~~~~~~0                                ";
    trainLayout += "               |                                ";
    trainLayout += "              R|                                ";
    trainLayout += "     M       ?R|                                ";
    trainLayout += "@==============@00E                             ";
    trainLayout += " 8        8                                     ";
    trainLayout += "                                                ";
}

if (carID == 8)
{
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "                                                ";
    trainLayout += "              0.0                               ";
    trainLayout += "     w       ?| |                               ";
    trainLayout += "@======T======@ @=0                             ";
    trainLayout += "       H          |                             ";
    trainLayout += "       H          |                             ";
    trainLayout += "   w   H          |                             ";
    trainLayout += "T------@          |                             ";
    trainLayout += "H                 |                             ";
    trainLayout += "H                 0                             ";
    trainLayout += "H       $      MRR00                            ";
    trainLayout += "@=================000E                          ";
    trainLayout += " 8           8                                  ";
    trainLayout += "                                                ";
}

currLevel.map[5] = trainLayout;
