spriteCheckDraw = -1;
var _xCheck = clamp(spriteCheckX, 0, 31);
var _yCheck = clamp(spriteCheckY, 0, 31);
var _checking = o35_Game.map[_xCheck][_yCheck];

switch (o35_Game.currentEnviron)
{
    case 1:
        FLsprite = s35_2_WallBackB;
        FRsprite = s35_2_WallBackB;
        
        switch (_checking)
        {
            case "1":
                spriteCheckDraw = s35_2_WallBackB;
                break;
            
            case ":":
                spriteCheckDraw = s35_WallBackBlank_Slime;
                break;
            
            case "4":
                spriteCheckDraw = s35_DoorFar_Slime;
                break;
            
            case "7":
                spriteCheckDraw = s35_DoorLockedFar_Slime;
                break;
            
            case "%":
                spriteCheckDraw = s35_HiddenDoorFar_Slime;
                break;
            
            case "8":
            case "*":
                spriteCheckDraw = s35_DoorOpenFar_Slime;
                break;
            
            case "T":
                spriteCheckDraw = s35_ShroomLitFar_Slime;
                break;
            
            case "t":
                spriteCheckDraw = s35_ShroomUnlitFar_Slime;
                break;
            
            default:
                if (ord(_checking) >= 65 && ord(_checking) < 73)
                    spriteCheckDraw = s35_GateClosedFar_Slime;
                else
                    spriteCheckDraw = -1;
                
                break;
        }
        
        break;
    
    case 2:
        FLsprite = s35_3_WallBackB;
        FRsprite = s35_3_WallBackB;
        
        switch (_checking)
        {
            case "1":
                spriteCheckDraw = s35_3_WallBackB;
                break;
            
            case ":":
                spriteCheckDraw = s35_WallBackBlank_Deep;
                break;
            
            case "4":
                spriteCheckDraw = s35_DoorFar_Deep;
                break;
            
            case "7":
                spriteCheckDraw = s35_DoorLockedFar_Deep;
                break;
            
            case "%":
                spriteCheckDraw = s35_HiddenDoorFar_Deep;
                break;
            
            case "8":
            case "*":
                spriteCheckDraw = s35_DoorOpenFar_Deep;
                break;
            
            case "T":
                spriteCheckDraw = s35_LightLitFar_Deep;
                break;
            
            case "t":
                spriteCheckDraw = s35_LightUnlitFar_Deep;
                break;
            
            default:
                if (ord(_checking) >= 65 && ord(_checking) < 73)
                    spriteCheckDraw = s35_GateClosedFar_Deep;
                else
                    spriteCheckDraw = -1;
                
                break;
        }
        
        break;
    
    default:
        FLsprite = s35_WallBackB;
        FRsprite = s35_WallBackB;
        
        switch (_checking)
        {
            case "1":
                spriteCheckDraw = s35_WallBackB;
                break;
            
            case ":":
                spriteCheckDraw = s35_WallBackBlank_Dungeon;
                break;
            
            case "4":
                spriteCheckDraw = s35_DoorFar_Dungeon;
                break;
            
            case "7":
                spriteCheckDraw = s35_DoorLockedFar_Dungeon;
                break;
            
            case "%":
                spriteCheckDraw = s35_HiddenDoorFar_Dungeon;
                break;
            
            case "8":
            case "*":
                spriteCheckDraw = s35_DoorOpenFar_Dungeon;
                break;
            
            case "T":
                spriteCheckDraw = s35_TorchLitFar_Dungeon;
                break;
            
            case "t":
                spriteCheckDraw = s35_TorchUnlitFar_Dungeon;
                break;
            
            default:
                if (ord(_checking) >= 65 && ord(_checking) < 73)
                    spriteCheckDraw = s35_GateClosedFar_Dungeon;
                else
                    spriteCheckDraw = -1;
                
                break;
        }
        
        break;
}
