spriteCheckDraw = -1;
var _xCheck = clamp(spriteCheckX, 0, 31);
var _yCheck = clamp(spriteCheckY, 0, 31);
var _checking = o35_Game.map[_xCheck][_yCheck];

switch (o35_Game.currentEnviron)
{
    case 1:
        FFsprite = s35_2_WallBackB;
        
        switch (_checking)
        {
            case "1":
                spriteCheckDraw = s35_2_WallLB;
                break;
            
            case ":":
                spriteCheckDraw = s35_WallSideBlank_Slime;
                break;
            
            case "4":
                spriteCheckDraw = s35_DoorSide_Slime;
                break;
            
            case "7":
                spriteCheckDraw = s35_DoorLockedSide_Slime;
                break;
            
            case "%":
                spriteCheckDraw = s35_HiddenDoorSide_Slime;
                break;
            
            case "8":
            case "*":
                spriteCheckDraw = s35_DoorOpenSide_Slime;
                break;
            
            case "T":
                spriteCheckDraw = s35_ShroomLitSide_Slime;
                break;
            
            case "t":
                spriteCheckDraw = s35_ShroomUnlitSide_Slime;
                break;
            
            default:
                if (ord(_checking) >= 65 && ord(_checking) < 73)
                    spriteCheckDraw = s35_GateClosedSide_Slime;
                
                break;
        }
        
        break;
    
    case 2:
        FFsprite = s35_3_WallBackB;
        
        switch (_checking)
        {
            case "1":
                spriteCheckDraw = s35_3_WallLB;
                break;
            
            case ":":
                spriteCheckDraw = s35_WallSideBlank_Deep;
                break;
            
            case "4":
                spriteCheckDraw = s35_DoorSide_Deep;
                break;
            
            case "7":
                spriteCheckDraw = s35_DoorLockedSide_Deep;
                break;
            
            case "%":
                spriteCheckDraw = s35_HiddenDoorSide_Deep;
                break;
            
            case "8":
            case "*":
                spriteCheckDraw = s35_DoorOpenSide_Deep;
                break;
            
            case "T":
                spriteCheckDraw = s35_LightLitSide_Deep;
                break;
            
            case "t":
                spriteCheckDraw = s35_LightUnlitSide_Deep;
                break;
            
            default:
                if (ord(_checking) >= 65 && ord(_checking) < 73)
                    spriteCheckDraw = s35_GateClosedSide_Deep;
                
                break;
        }
        
        break;
    
    default:
        FFsprite = s35_WallBackB;
        
        switch (_checking)
        {
            case "1":
                spriteCheckDraw = s35_WallLB;
                break;
            
            case ":":
                spriteCheckDraw = s35_WallSideBlank_Dungeon;
                break;
            
            case "4":
                spriteCheckDraw = s35_DoorSide_Dungeon;
                break;
            
            case "7":
                spriteCheckDraw = s35_DoorLockedSide_Dungeon;
                break;
            
            case "%":
                spriteCheckDraw = s35_HiddenDoorSide_Dungeon;
                break;
            
            case "8":
            case "*":
                spriteCheckDraw = s35_DoorOpenSide_Dungeon;
                break;
            
            case "T":
                spriteCheckDraw = s35_TorchLitSide_Dungeon;
                break;
            
            case "t":
                spriteCheckDraw = s35_TorchUnlitSide_Dungeon;
                break;
            
            default:
                if (ord(_checking) >= 65 && ord(_checking) < 73)
                    spriteCheckDraw = s35_GateClosedSide_Dungeon;
                
                break;
        }
        
        break;
}
