if (instance_exists(oCutsceneControl))
    exit;

var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));

if (flashCount > 0)
{
    draw_set_color(flashCol);
    draw_set_alpha(clamp(flashCount / 30, 0, 1));
    draw_rectangle(0, 0, 384, 216, false);
    draw_set_alpha(1);
}

draw_sprite(s35_hudBG, 0, camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)));
draw_sprite(s35_hudBG, 1, _xview + 312, _yview);

if (stageCount > 0 && descending != 0)
{
    scrSetFont(global.fontTall);
    scrDrawTextCentered(scrStringExt("descent_format", currentFloor, 0, true), 0, 92, 8, 384);
    scrSetFont(global.fontDefault);
    scrDrawTextCentered(scrStringExt(currentFloorName, currentFloor, 0, true), 0, 108, 8, 384);
}

draw_set_color(global.palette[0]);
scrDrawTextCenteredPoint(string(essenceShow), _xview + 36, _yview + 17, 8);
draw_text(_xview + 40, _yview + 25 + 16, statSTR);
draw_text(_xview + 40, _yview + 25 + 32, statCON);
draw_text(_xview + 40, _yview + 25 + 48, statWIS);

if (debugOn)
{
}

scr35_DrawStatsUI();
scr35_DrawMiniMap(328, 8, 5, true);
scr35_DrawSlimeStatus();

switch (gameState)
{
    case UnknownEnum.Value_m99:
        if (!instance_exists(o35_Player) && !instance_exists(oTextBox))
        {
            draw_set_colour(c_black);
            draw_rectangle(_xview + 144, _yview + 80, _xview + 168 + 72, _yview + 80 + 48, false);
            draw_set_colour(c_white);
            scrSetFont(global.fontTall);
            scrDrawTextCentered(scrString("game_over"), _xview, (_yview + 108) - 12, 8, 384);
            scrSetFont(global.fontDefault);
        }
        
        break;
    
    case UnknownEnum.Value_m1:
        scr35_DrawFightUI();
        break;
    
    case UnknownEnum.Value_0:
        scr35_DrawWaitUI();
        break;
    
    case UnknownEnum.Value_1:
        scr35_DrawFightUI();
        break;
    
    case UnknownEnum.Value_2:
        if (scr35_DrawFightUI() == 0)
            scr35_DrawWaitUI();
        
        break;
    
    case UnknownEnum.Value_3:
    case UnknownEnum.Value_4:
    case UnknownEnum.Value_7:
        scr35_DrawWaitUI();
        scr35_DrawMenuUI();
        break;
    
    case UnknownEnum.Value_5:
        scr35_DrawWaitUI();
        scr35_DrawShopUI();
        break;
    
    case UnknownEnum.Value_6:
        scr35_DrawWaitUI();
        scr35_DrawThroneUI();
        break;
    
    case UnknownEnum.Value_11:
        scr35_DrawWaitUI();
        scr35_DrawWishUI();
        break;
    
    case UnknownEnum.Value_9:
        scr35_DrawWaitUI();
        
        if (!instance_exists(oTextBox))
            scr35_DrawMiniMap(128, 48, 16, false);
        
        break;
}

scr35_DrawStatusUI();

enum UnknownEnum
{
    Value_m99 = -99,
    Value_m1 = -1,
    Value_0,
    Value_1,
    Value_2,
    Value_3,
    Value_4,
    Value_5,
    Value_6,
    Value_7,
    Value_9 = 9,
    Value_11 = 11
}
