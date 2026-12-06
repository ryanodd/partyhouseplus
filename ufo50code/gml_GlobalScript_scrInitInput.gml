function scrInitInput()
{
    scrOpenConfig();
    global.joySlot[0] = 0;
    global.joySlot[1] = 1;
    global.joyConnected = gamepad_is_connected(0);
    global.inputFocus = scrReadConfig("inputFocus", global.joyConnected + 1);
    
    if (!global.joyConnected)
        global.inputFocus = 1;
    
    global.DEFAULT_KEY[0][0] = 38;
    global.DEFAULT_KEY[0][1] = 40;
    global.DEFAULT_KEY[0][2] = 37;
    global.DEFAULT_KEY[0][3] = 39;
    global.DEFAULT_KEY[0][4] = 88;
    global.DEFAULT_KEY[0][5] = 90;
    global.DEFAULT_KEY[0][6] = 68;
    global.DEFAULT_JOY[0][0] = 32781;
    global.DEFAULT_JOY[0][1] = 32782;
    global.DEFAULT_JOY[0][2] = 32783;
    global.DEFAULT_JOY[0][3] = 32784;
    global.DEFAULT_JOY[0][4] = 32771;
    global.DEFAULT_JOY[0][5] = 32769;
    global.DEFAULT_JOY[0][6] = 32778;
    global.DEFAULT_KEY[1][0] = 101;
    global.DEFAULT_KEY[1][1] = 98;
    global.DEFAULT_KEY[1][2] = 97;
    global.DEFAULT_KEY[1][3] = 99;
    global.DEFAULT_KEY[1][4] = 35;
    global.DEFAULT_KEY[1][5] = 46;
    global.DEFAULT_KEY[1][6] = 33;
    global.DEFAULT_JOY[1][0] = 32781;
    global.DEFAULT_JOY[1][1] = 32782;
    global.DEFAULT_JOY[1][2] = 32783;
    global.DEFAULT_JOY[1][3] = 32784;
    global.DEFAULT_JOY[1][4] = 32771;
    global.DEFAULT_JOY[1][5] = 32769;
    global.DEFAULT_JOY[1][6] = 32778;
    
    for (var p = 0; p <= 1; p++)
    {
        for (var i = 0; i < 7; i++)
            global.keyMap[p][i] = scrReadConfig("P" + string(p + 1) + "key" + string(i), global.DEFAULT_KEY[p][i]);
        
        for (var i = 0; i < 7; i++)
            global.joyMap[p][i] = scrReadConfig("P" + string(p + 1) + "joy" + string(i), global.DEFAULT_JOY[p][i]);
    }
    
    global.doubledUpButtons[0] = scrReadConfig("doubledUpButtonsP1", true);
    global.doubledUpButtons[1] = scrReadConfig("doubledUpButtonsP2", true);
    global.altFire1[0] = scrReadConfig("altFire1P1", 32770);
    global.altFire1[1] = scrReadConfig("altFire1P2", 32770);
    global.altFire2[0] = scrReadConfig("altFire2P1", 32772);
    global.altFire2[1] = scrReadConfig("altFire2P2", 32772);
    global.invertedButtons[0] = scrReadConfig("invertedButtonsP1", false);
    global.invertedButtons[1] = scrReadConfig("invertedButtonsP2", false);
    gamepad_set_axis_deadzone(0, 0);
    gamepad_set_axis_deadzone(1, 0);
    
    for (var i = 0; i < 223; i++)
    {
        switch (i)
        {
            case 8:
                global.KEY_ICON_WIDTH[i] = 16;
                global.KEY_ASSIGNABLE[i] = true;
                break;
            
            case 9:
                global.KEY_ICON_WIDTH[i] = 16;
                global.KEY_ASSIGNABLE[i] = true;
                break;
            
            case 13:
                global.KEY_ICON_WIDTH[i] = 16;
                global.KEY_ASSIGNABLE[i] = false;
                break;
            
            case 16:
                global.KEY_ICON_WIDTH[i] = 16;
                global.KEY_ASSIGNABLE[i] = true;
                break;
            
            case 19:
                global.KEY_ICON_WIDTH[i] = 16;
                global.KEY_ASSIGNABLE[i] = true;
                break;
            
            case 20:
                global.KEY_ICON_WIDTH[i] = 16;
                global.KEY_ASSIGNABLE[i] = true;
                break;
            
            case 27:
                global.KEY_ICON_WIDTH[i] = 16;
                global.KEY_ASSIGNABLE[i] = false;
                break;
            
            case 32:
                global.KEY_ICON_WIDTH[i] = 16;
                global.KEY_ASSIGNABLE[i] = true;
                break;
            
            case 33:
                global.KEY_ICON_WIDTH[i] = 16;
                global.KEY_ASSIGNABLE[i] = true;
                break;
            
            case 34:
                global.KEY_ICON_WIDTH[i] = 16;
                global.KEY_ASSIGNABLE[i] = true;
                break;
            
            case 35:
                global.KEY_ICON_WIDTH[i] = 16;
                global.KEY_ASSIGNABLE[i] = true;
                break;
            
            case 36:
                global.KEY_ICON_WIDTH[i] = 16;
                global.KEY_ASSIGNABLE[i] = true;
                break;
            
            case 37:
            case 38:
            case 39:
            case 40:
                global.KEY_ICON_WIDTH[i] = 8;
                global.KEY_ASSIGNABLE[i] = true;
                break;
            
            case 45:
                global.KEY_ICON_WIDTH[i] = 16;
                global.KEY_ASSIGNABLE[i] = true;
                break;
            
            case 46:
                global.KEY_ICON_WIDTH[i] = 16;
                global.KEY_ASSIGNABLE[i] = true;
                break;
            
            case 48:
            case 49:
            case 50:
            case 51:
            case 52:
            case 53:
            case 54:
            case 55:
            case 56:
            case 57:
                global.KEY_ICON_WIDTH[i] = 8;
                global.KEY_ASSIGNABLE[i] = true;
                break;
            
            case 65:
            case 66:
            case 67:
            case 68:
            case 69:
            case 70:
            case 71:
            case 72:
            case 73:
            case 74:
            case 75:
            case 76:
            case 77:
            case 78:
            case 79:
            case 80:
            case 81:
            case 82:
            case 83:
            case 84:
            case 85:
            case 86:
            case 87:
            case 88:
            case 89:
            case 90:
                global.KEY_ICON_WIDTH[i] = 8;
                global.KEY_ASSIGNABLE[i] = true;
                break;
            
            case 96:
            case 97:
            case 98:
            case 99:
            case 100:
            case 101:
            case 102:
            case 103:
            case 104:
            case 105:
                global.KEY_ICON_WIDTH[i] = 16;
                global.KEY_ASSIGNABLE[i] = true;
                break;
            
            case 106:
                global.KEY_ICON_WIDTH[i] = 8;
                global.KEY_ASSIGNABLE[i] = true;
                break;
            
            case 107:
                global.KEY_ICON_WIDTH[i] = 8;
                global.KEY_ASSIGNABLE[i] = true;
                break;
            
            case 109:
                global.KEY_ICON_WIDTH[i] = 8;
                global.KEY_ASSIGNABLE[i] = true;
                break;
            
            case 110:
                global.KEY_ICON_WIDTH[i] = 8;
                global.KEY_ASSIGNABLE[i] = true;
                break;
            
            case 111:
                global.KEY_ICON_WIDTH[i] = 8;
                global.KEY_ASSIGNABLE[i] = true;
                break;
            
            case 112:
                global.KEY_ICON_WIDTH[i] = 16;
                global.KEY_ASSIGNABLE[i] = false;
                break;
            
            case 113:
            case 114:
            case 115:
            case 116:
            case 117:
            case 118:
            case 119:
            case 120:
            case 121:
            case 122:
            case 123:
                global.KEY_ICON_WIDTH[i] = 16;
                global.KEY_ASSIGNABLE[i] = true;
                break;
            
            case 144:
                global.KEY_ICON_WIDTH[i] = 16;
                global.KEY_ASSIGNABLE[i] = true;
                break;
            
            case 145:
                global.KEY_ICON_WIDTH[i] = 16;
                global.KEY_ASSIGNABLE[i] = true;
                break;
            
            case 162:
            case 163:
                global.KEY_ICON_WIDTH[i] = 16;
                global.KEY_ASSIGNABLE[i] = true;
                break;
            
            case 164:
            case 165:
                global.KEY_ICON_WIDTH[i] = 16;
                global.KEY_ASSIGNABLE[i] = true;
                break;
            
            case 186:
                global.KEY_ICON_WIDTH[i] = 8;
                global.KEY_ASSIGNABLE[i] = true;
                break;
            
            case 187:
                global.KEY_ICON_WIDTH[i] = 8;
                global.KEY_ASSIGNABLE[i] = true;
                break;
            
            case 188:
                global.KEY_ICON_WIDTH[i] = 8;
                global.KEY_ASSIGNABLE[i] = true;
                break;
            
            case 189:
                global.KEY_ICON_WIDTH[i] = 8;
                global.KEY_ASSIGNABLE[i] = true;
                break;
            
            case 190:
                global.KEY_ICON_WIDTH[i] = 8;
                global.KEY_ASSIGNABLE[i] = true;
                break;
            
            case 191:
                global.KEY_ICON_WIDTH[i] = 8;
                global.KEY_ASSIGNABLE[i] = true;
                break;
            
            case 192:
                global.KEY_ICON_WIDTH[i] = 8;
                global.KEY_ASSIGNABLE[i] = true;
                break;
            
            case 219:
                global.KEY_ICON_WIDTH[i] = 8;
                global.KEY_ASSIGNABLE[i] = true;
                break;
            
            case 220:
                global.KEY_ICON_WIDTH[i] = 8;
                global.KEY_ASSIGNABLE[i] = true;
                break;
            
            case 221:
                global.KEY_ICON_WIDTH[i] = 8;
                global.KEY_ASSIGNABLE[i] = true;
                break;
            
            case 222:
                global.KEY_ICON_WIDTH[i] = 8;
                global.KEY_ASSIGNABLE[i] = true;
                break;
            
            default:
                global.KEY_ICON_WIDTH[i] = 0;
                global.KEY_ASSIGNABLE[i] = false;
                break;
        }
    }
    
    scrDefineIconStyles();
    global.joyType[0] = scrReadConfig("joyTypeP1", scrDetectJoyType(0));
    global.joyType[1] = scrReadConfig("joyTypeP2", scrDetectJoyType(1));
    
    for (var i = 0; i <= 14; i++)
    {
        switch (i)
        {
            case 0:
                global.JOY_UP_INDEX = i;
                global.JOY_ICON_WIDTH[i] = 8;
                global.JOY_ASSIGNABLE[i] = true;
                break;
            
            case 1:
                global.JOY_DOWN_INDEX = i;
                global.JOY_ICON_WIDTH[i] = 8;
                global.JOY_ASSIGNABLE[i] = true;
                break;
            
            case 2:
                global.JOY_LEFT_INDEX = i;
                global.JOY_ICON_WIDTH[i] = 8;
                global.JOY_ASSIGNABLE[i] = true;
                break;
            
            case 3:
                global.JOY_RIGHT_INDEX = i;
                global.JOY_ICON_WIDTH[i] = 8;
                global.JOY_ASSIGNABLE[i] = true;
                break;
            
            case 4:
                global.JOY_FACE1_INDEX = i;
                global.JOY_ICON_WIDTH[i] = 8;
                global.JOY_ASSIGNABLE[i] = true;
                break;
            
            case 5:
                global.JOY_FACE2_INDEX = i;
                global.JOY_ICON_WIDTH[i] = 8;
                global.JOY_ASSIGNABLE[i] = true;
                break;
            
            case 6:
                global.JOY_FACE3_INDEX = i;
                global.JOY_ICON_WIDTH[i] = 8;
                global.JOY_ASSIGNABLE[i] = true;
                break;
            
            case 7:
                global.JOY_FACE4_INDEX = i;
                global.JOY_ICON_WIDTH[i] = 8;
                global.JOY_ASSIGNABLE[i] = true;
                break;
            
            case 8:
                global.JOY_SHOULDERL_INDEX = i;
                global.JOY_ICON_WIDTH[i] = 16;
                global.JOY_ASSIGNABLE[i] = true;
                break;
            
            case 9:
                global.JOY_SHOULDERR_INDEX = i;
                global.JOY_ICON_WIDTH[i] = 16;
                global.JOY_ASSIGNABLE[i] = true;
                break;
            
            case 10:
                global.JOY_SHOULDERLB_INDEX = i;
                global.JOY_ICON_WIDTH[i] = 16;
                global.JOY_ASSIGNABLE[i] = true;
                break;
            
            case 11:
                global.JOY_SHOULDERRB_INDEX = i;
                global.JOY_ICON_WIDTH[i] = 16;
                global.JOY_ASSIGNABLE[i] = true;
                break;
            
            case 12:
                global.JOY_SELECT_INDEX = i;
                global.JOY_ICON_WIDTH[i] = 16;
                global.JOY_ASSIGNABLE[i] = false;
                break;
            
            case 13:
                global.JOY_START_INDEX = i;
                global.JOY_ICON_WIDTH[i] = 16;
                global.JOY_ASSIGNABLE[i] = true;
                break;
            
            case 14:
                global.JOY_UNKNOWN_INDEX = i;
                global.JOY_ICON_WIDTH[i] = 8;
                global.JOY_ASSIGNABLE[i] = false;
        }
    }
    
    scrCloseConfig();
    global.amPressUp = false;
    global.amHoldUp = false;
    global.amPressDown = false;
    global.amHoldDown = false;
    global.amPressLeft = false;
    global.amHoldLeft = false;
    global.amPressRight = false;
    global.amHoldRight = false;
    global.amFire1pressed = false;
    global.amFire1 = false;
    global.amFire1released = false;
    global.amFire2pressed = false;
    global.amFire2 = false;
    global.amFire2released = false;
    padCount = -1;
    scrFixJoyDisconnect();
}
