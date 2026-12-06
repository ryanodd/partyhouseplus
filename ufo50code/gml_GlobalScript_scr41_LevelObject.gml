function scr41_LevelObject()
{
    if (global.mmObjUnder.type == o41_Max)
    {
        map = "";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                        H                               ";
        map += "                                        --                              ";
        map += "            --                                                     --   ";
        map += "                                                --                      ";
        map += "                          --       F                          --        ";
        map += "        --       F                --       --            --             ";
        map += "                --          --                              --          ";
        map += "                                                                        ";
        map += "                                                   F                    ";
        map += "                        --                        --                    ";
        map += "   OO                                                  o                ";
        map += " MoOO            oo         Fo              oo         oo       F     o ";
        sub[0].map = map;
        sub[0].starting = true;
        sub[0].reward = 0;
        microColors = false;
        microColors[0] = 2;
        microColors[1] = 18;
        microColors[2] = 25;
        microColorTotal = 3;
        
        for (var i = 0; i < 8; i++)
        {
            for (var j = 0; j < 3; j++)
                microPattern[i][j] = scrChoose(2, 18, 24);
        }
        
        return true;
    }
    
    if (global.mmObjUnder.type == o41_Mouse)
    {
        map = "";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                        --                              ";
        map += "                                                                        ";
        map += "                                                --                 --   ";
        map += "          --              --                                            ";
        map += "             --  F                         --            --             ";
        map += "                --          --                              --  F       ";
        map += "     --                                                        --       ";
        map += "                                   --             M                     ";
        map += "                        --                        --                    ";
        map += "          oo                                 o                          ";
        map += "   oo   oooo               o        F        o           oo        o o  ";
        sub[0].map = map;
        sub[0].starting = true;
        sub[0].reward = 0;
        microColors = false;
        microColors[0] = 7;
        microColors[1] = 25;
        microColors[2] = 27;
        microColorTotal = 3;
        
        for (var i = 0; i < 8; i++)
        {
            for (var j = 0; j < 3; j++)
                microPattern[i][j] = scrChoose(7, 24, 27);
        }
        
        return true;
    }
    
    if (global.mmObjUnder.type == o41_Mouse2)
    {
        map = "";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                        --                              ";
        map += "                                                                        ";
        map += "                                                --                 --   ";
        map += "          --              --                                            ";
        map += "             --                                          --             ";
        map += "                --                                          --          ";
        map += "     --                            %                           --       ";
        map += "                                 ------                                 ";
        map += "                        --                        --                    ";
        map += "  o                                                         oo     oo   ";
        map += "  o   oo   M     ooo                         oo          ooooo     oo   ";
        sub[0].map = map;
        sub[0].starting = true;
        sub[0].reward = 0;
        microColors = false;
        microColors[0] = 7;
        microColors[1] = 25;
        microColors[2] = 27;
        microColorTotal = 3;
        sub[0].specialObj = o41_PlasmageRat;
        
        for (var i = 0; i < 8; i++)
        {
            for (var j = 0; j < 3; j++)
                microPattern[i][j] = scrChoose(7, 24, 27);
        }
        
        return true;
    }
    
    if (global.mmObjUnder.type == o41_DustBunny4a)
    {
        map = "";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "            &&%                        M                 ----           ";
        map += "           --------                 ------                              ";
        map += "                                                                        ";
        map += "                           &                                    &&      ";
        map += "          %                &                                    &&      ";
        map += "        &&&     &&        &&     &&                    &       &&&    &&";
        map += "    %&&&&&&&   &&&&    %  &&&  &&&&       &&   &&%   &&&&  %  &&&&% &&&&";
        sub[0].map = map;
        sub[0].starting = true;
        sub[0].reward = 0;
        sub[0].specialObj = o41_DustMite;
        sub[0].specialObj2 = o41_MicroDust;
        microColors = false;
        microColors[0] = 8;
        microColors[1] = 6;
        microColors[2] = 22;
        microColorTotal = 3;
        microBGColor = 29;
        
        for (var i = 0; i < 8; i++)
        {
            for (var j = 0; j < 3; j++)
                microPattern[i][j] = scrChoose(8, 6, 22);
        }
        
        return true;
    }
    
    if (object_get_parent(global.mmObjUnder.type) == o41__NPCDustBunnyParent || global.mmObjUnder.type == o41_SmallDustSpecial)
    {
        map = "";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                      &&                                                ";
        map += "                    -------                                             ";
        map += "                                                                  &     ";
        map += "              &                  &                          --------    ";
        map += "     &&&      &                  &&  M&&               &&               ";
        map += "    &&&&     &&&&          &   &&&&&&&&&  &&   &&    &&&&&    &         ";
        sub[0].map = map;
        sub[0].starting = true;
        sub[0].reward = 0;
        sub[0].specialObj = o41_DustMite;
        sub[0].specialObj2 = o41_MicroDust;
        
        if (global.mmObjUnder.type == o41_SmallDustSpecial)
            sub[0].specialObj2 = o41_MicroDustSpecial;
        
        microColors = false;
        microColors[0] = 8;
        microColors[1] = 6;
        microColors[2] = 22;
        microColorTotal = 3;
        microBGColor = 29;
        
        if (global.mmObjUnder.type == o41_SmallDustSpecial)
        {
            microColors[0] = 4;
            microColors[1] = 13;
            microColors[2] = 21;
            microColorTotal = 3;
            microBGColor = 29;
        }
        
        for (var i = 0; i < 8; i++)
        {
            for (var j = 0; j < 3; j++)
            {
                microPattern[i][j] = scrChoose(8, 6, 22);
                
                if (global.mmObjUnder.type == o41_SmallDustSpecial)
                    microPattern[i][j] = scrChoose(4, 13, 21);
            }
        }
        
        return true;
    }
    
    if (global.mmObjUnder.type == o41_Roach)
    {
        map = "";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "     &&&                             M&&               &&               ";
        map += "    &&&&     &&&&          &   &&&&&&&&&  &&   &&    &&&&&    &         ";
        sub[0].map = map;
        sub[0].starting = true;
        sub[0].reward = 0;
        sub[0].specialObj = -4;
        sub[0].specialObj2 = o41_ChitinBlock;
        microColors = false;
        microColors[0] = 25;
        microColors[1] = 26;
        microColors[2] = 27;
        microColorTotal = 3;
        microBGColor = 24;
        
        for (var i = 0; i < 8; i++)
        {
            for (var j = 0; j < 3; j++)
                microPattern[i][j] = scrChoose(25, 26, 27);
        }
        
        return true;
    }
    
    if (global.mmObjUnder.type == o41_BlockerBug)
    {
        map = "";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                   ----                                                 ";
        map += "     &OO                             MOOOO             &&               ";
        map += "    &&OO     &&&&          &     &&&&&OOOO&&   &&    &&&&&    &         ";
        sub[0].map = map;
        sub[0].starting = true;
        sub[0].reward = 0;
        sub[0].specialObj = -4;
        sub[0].specialObj2 = o41_BlockerBlock;
        microColors = false;
        microColors[0] = 3;
        microColors[1] = 20;
        microColors[2] = 29;
        microColorTotal = 3;
        microBGColor = 24;
        
        for (var i = 0; i < 8; i++)
        {
            for (var j = 0; j < 3; j++)
                microPattern[i][j] = scrChoose(3, 20, 29);
        }
        
        return true;
    }
    
    if (global.mmObjUnder.type == o41_Invincibeetle)
    {
        map = "";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                              -----     ";
        map += "                  ----                   1                              ";
        map += "     &OO                              OOOO         OOOO&&               ";
        map += "    &&OO    M&&&&          &   &&&&   OOOO     &&  OOOO&&&              ";
        sub[0].map = map;
        sub[0].starting = true;
        sub[0].reward = 0;
        sub[0].specialObj = o41_UpgradeArmor;
        sub[0].specialObj2 = o41_SturdyBlock;
        microColors = false;
        microColors[0] = 4;
        microColors[1] = 13;
        microColors[2] = 21;
        microColorTotal = 3;
        
        for (var i = 0; i < 8; i++)
        {
            for (var j = 0; j < 3; j++)
                microPattern[i][j] = scrChoose(4, 13, 21);
        }
        
        return true;
    }
    
    if (global.mmObjUnder.type == o41_NPC1)
    {
        map = "";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                        --              ";
        map += "            --                                                          ";
        map += "               +            --                                          ";
        map += "               --                                --             --      ";
        map += "     --                                --            --                 ";
        map += "                     --                                                 ";
        map += "         --                    OO  --                                -- ";
        map += "                               OO           --              --          ";
        map += "   OO                      OOOOOO                                       ";
        map += " ooOO         oo        F oOOOOOO    M          ooo              F      ";
        sub[0].map = map;
        sub[0].starting = true;
        sub[0].reward = 0;
        o41_Game.microColors = false;
        o41_Game.microColors[0] = 0;
        o41_Game.microColors[1] = 4;
        o41_Game.microColorTotal = 2;
        
        for (var i = 0; i < 8; i++)
        {
            for (var j = 0; j < 3; j++)
                o41_Game.microPattern[i][j] = scrChoose(0, 4);
        }
        
        return true;
    }
    
    if (global.mmObjUnder.type == o41_KingMittens || global.mmObjUnder.type == o41_KingMittensB)
    {
        map = "";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                        +               ";
        map += "                                                        --              ";
        map += "            --                                                          ";
        map += "                            --                                          ";
        map += "               --                                --             --      ";
        map += "     --                                --            --                 ";
        map += "                     --                                                 ";
        map += "         --                    OO  --                                -- ";
        map += "                               OO           --              --          ";
        map += "   OO                      OOOOOO                                       ";
        map += " ooOO         oo        F oOOOOOO    M          ooo              F      ";
        sub[0].map = map;
        sub[0].starting = true;
        sub[0].reward = 0;
        o41_Game.microColors = false;
        o41_Game.microColors[0] = 14;
        o41_Game.microColors[1] = 22;
        o41_Game.microColors[2] = 30;
        o41_Game.microColorTotal = 3;
        
        for (var i = 0; i < 8; i++)
        {
            for (var j = 0; j < 3; j++)
                o41_Game.microPattern[i][j] = scrChoose(14, 22, 30);
        }
        
        return true;
    }
    
    if (global.mmObjUnder.type == o41_FlyLampian)
    {
        map = "";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "            --                                                          ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "     --                                              --                 ";
        map += "                                     --                                 ";
        map += "         --                                                             ";
        map += "                            M               --                          ";
        map += "   OO                      OOOOOO                          OO           ";
        map += " ooOO         oo    %     oOOOOOO                &       ooOO           ";
        sub[0].map = map;
        sub[0].starting = true;
        sub[0].reward = 0;
        sub[0].specialObj = o41_LampianFly1;
        sub[0].specialObj2 = o41_LampianFly2;
        return true;
    }
    
    if (global.mmObjUnder.type == o41_FlyAlgean && global.mmObjUnder.faceDirection == RIGHT)
    {
        map = "";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "            --                                                          ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "     --                                              --                 ";
        map += "                     --              --                                 ";
        map += "         --                                                             ";
        map += "                              oo            --                          ";
        map += "                              oooo                                      ";
        map += "                         M   oooooo                         %&          ";
        sub[0].map = map;
        sub[0].starting = true;
        sub[0].reward = 0;
        sub[0].specialObj = o41_AlgeanPilot;
        sub[0].specialObj2 = o41_AlgeanHorn;
        return true;
    }
    
    if (global.mmObjUnder.type == o41_FlyAlgean && global.mmObjUnder.faceDirection == LEFT)
    {
        map = "";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                          --            ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "              --                                                        ";
        map += "                        --                         --            --     ";
        map += "                                                                        ";
        map += "                                   oo                        --         ";
        map += "                   --              oooo                                 ";
        map += "         &%                       oooooo   M                            ";
        sub[0].map = map;
        sub[0].starting = true;
        sub[0].reward = 0;
        sub[0].specialObj = o41_AlgeanPilot;
        sub[0].specialObj2 = o41_AlgeanHorn;
        return true;
    }
    
    if (global.mmObjUnder.type == o41_DeadFly)
    {
        map = "";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "               --                                                       ";
        map += "     --                                              --                 ";
        map += "                     --              --                                 ";
        map += "         --                                 o                           ";
        map += "                                            --                          ";
        map += "                                                                        ";
        map += "                   o     M   o oo  o     o      o       %    &          ";
        sub[0].map = map;
        sub[0].starting = true;
        sub[0].reward = 0;
        sub[0].specialObj = o41_AlgeanDead;
        sub[0].specialObj2 = o41_AlgeanHornBroken;
        return true;
    }
    
    if (global.mmObjUnder.isMicro)
    {
        map = "";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                   M                                    ";
        sub[0].map = map;
        sub[0].starting = true;
        sub[0].reward = 0;
        return true;
    }
    
    return false;
}
