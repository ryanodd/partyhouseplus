spriteCheckDraw = -1;
var _checking = o35_Game.map[spriteCheckX][spriteCheckY];

switch (floor(o35_Game.currentEnviron))
{
    case 1:
        switch (_checking)
        {
            case "0":
                break;
            
            case "1":
                spriteCheckDraw = s35_2_WallFrontB;
                break;
            
            case ":":
                spriteCheckDraw = s35_WallFrontBlank_Slime;
                break;
            
            case "4":
                spriteCheckDraw = s35_DoorNear_Slime;
                break;
            
            case "7":
                spriteCheckDraw = s35_DoorLockedNear_Slime;
                break;
            
            case "%":
                spriteCheckDraw = s35_HiddenDoorNear_Slime;
                break;
            
            case "8":
                spriteCheckDraw = s35_DoorOpenNear_Slime;
                break;
            
            case "*":
                spriteCheckDraw = s35_SetpieceEntrance_Slime;
                break;
            
            case "T":
                spriteCheckDraw = s35_ShroomLitNear_Slime;
                break;
            
            case "t":
                spriteCheckDraw = s35_ShroomUnlitNear_Slime;
                break;
            
            default:
                if (ord(_checking) >= 65 && ord(_checking) < 73)
                    spriteCheckDraw = s35_GateClosedNear_Slime;
                
                break;
        }
        
        break;
    
    case 2:
        switch (_checking)
        {
            case "0":
                break;
            
            case "1":
                spriteCheckDraw = s35_3_WallFrontB;
                break;
            
            case ":":
                spriteCheckDraw = s35_WallFrontBlank_Deep;
                break;
            
            case "4":
                spriteCheckDraw = s35_DoorNear_Deep;
                break;
            
            case "7":
                spriteCheckDraw = s35_DoorLockedNear_Deep;
                break;
            
            case "%":
                spriteCheckDraw = s35_HiddenDoorNear_Deep;
                break;
            
            case "8":
                spriteCheckDraw = s35_DoorOpenNear_Deep;
                break;
            
            case "*":
                spriteCheckDraw = s35_SetpieceEntrance_Deep;
                break;
            
            case "T":
                spriteCheckDraw = s35_LightLitNear_Deep;
                break;
            
            case "t":
                spriteCheckDraw = s35_LightUnlitNear_Deep;
                break;
            
            default:
                if (ord(_checking) >= 65 && ord(_checking) < 73)
                    spriteCheckDraw = s35_GateClosedNear_Deep;
                
                break;
        }
        
        break;
    
    default:
        switch (_checking)
        {
            case "0":
                break;
            
            case "1":
                spriteCheckDraw = s35_WallFrontB;
                break;
            
            case ":":
                spriteCheckDraw = s35_WallFrontBlank_Dungeon;
                break;
            
            case "4":
                spriteCheckDraw = s35_DoorNear_Dungeon;
                break;
            
            case "7":
                spriteCheckDraw = s35_DoorLockedNear_Dungeon;
                break;
            
            case "%":
                spriteCheckDraw = s35_HiddenDoorNear_Dungeon;
                break;
            
            case "8":
                spriteCheckDraw = s35_DoorOpenNear_Dungeon;
                break;
            
            case "*":
                spriteCheckDraw = s35_SetpieceEntrance_Dungeon;
                break;
            
            case "T":
                spriteCheckDraw = s35_TorchLitNear_Dungeon;
                break;
            
            case "t":
                spriteCheckDraw = s35_TorchUnlitNear_Dungeon;
                break;
            
            default:
                if (ord(_checking) >= 65 && ord(_checking) < 73)
                    spriteCheckDraw = s35_GateClosedNear_Dungeon;
                
                break;
        }
}
