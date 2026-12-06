if (instance_exists(oCutsceneControl) || instance_exists(oDCut))
    exit;

var _scoreDraw = score_45[sel];

if (room == rm45_CyberOwls2)
    _scoreDraw = score_45[4];

switch (state)
{
    case -99:
        if (miscCount < 190)
        {
            var _x1 = camera_get_view_x(view_get_camera(0));
            var _y1 = camera_get_view_y(view_get_camera(0)) + 80;
            var _x2 = _x1 + 384;
            var _y2 = (_y1 + 48) - 1;
            draw_rectangle_color(_x1, _y1, _x2, _y2, c_black, c_black, c_black, c_black, false);
            
            if (modeTransition == 0)
            {
                scrSetFont(global.fontTall);
                scrDrawTextCentered(scrString("mission_fail_line1"), camera_get_view_x(view_get_camera(0)), (camera_get_view_y(view_get_camera(0)) + 108) - 20, 8, 384);
                scrDrawTextCentered(scrString("mission_fail_line2"), camera_get_view_x(view_get_camera(0)), (camera_get_view_y(view_get_camera(0)) + 108) - 2, 8, 384);
                scrSetFont(global.fontDefault);
            }
        }
        else if (miscCount < 110)
        {
            var _h = 24 * clamp((miscCount - 90) / 20, 0, 1);
            var _x1 = camera_get_view_x(view_get_camera(0));
            var _y1 = camera_get_view_y(view_get_camera(0)) + 80 + _h;
            var _x2 = _x1 + 384;
            var _y2 = (camera_get_view_y(view_get_camera(0)) + 128) - _h;
            draw_rectangle_color(_x1, _y1, _x2, _y2, c_black, c_black, c_black, c_black, false);
        }
        
        break;
    
    case 100:
    case 103:
    case 1000:
        if (miscCount < 190)
        {
            var _x1 = camera_get_view_x(view_get_camera(0));
            var _y1 = camera_get_view_y(view_get_camera(0)) + 80;
            var _x2 = _x1 + 384;
            var _y2 = (_y1 + 48) - 1;
            draw_rectangle_color(_x1, _y1, _x2, _y2, c_black, c_black, c_black, c_black, false);
            
            if (modeTransition == 0)
            {
                scrSetFont(global.fontTall);
                scrDrawTextCentered(scrString("mission_win_line1"), camera_get_view_x(view_get_camera(0)), (camera_get_view_y(view_get_camera(0)) + 108) - 20, 8, 384);
                
                if (state == 1000)
                    scrDrawTextCentered(scrString("mission_win_line3"), camera_get_view_x(view_get_camera(0)), (camera_get_view_y(view_get_camera(0)) + 108) - 2, 8, 384);
                else
                    scrDrawTextCentered(scrString("mission_win_line2"), camera_get_view_x(view_get_camera(0)), (camera_get_view_y(view_get_camera(0)) + 108) - 2, 8, 384);
                
                scrSetFont(global.fontDefault);
            }
        }
        else if (miscCount < 210)
        {
            var _h = 24 * clamp((miscCount - 190) / 20, 0, 1);
            var _x1 = camera_get_view_x(view_get_camera(0));
            var _y1 = camera_get_view_y(view_get_camera(0)) + 80 + _h;
            var _x2 = _x1 + 384;
            var _y2 = (camera_get_view_y(view_get_camera(0)) + 128) - _h;
            draw_rectangle_color(_x1, _y1, _x2, _y2, c_black, c_black, c_black, c_black, false);
        }
        
        break;
    
    case 0:
        scr45_UIStageSelect();
        break;
    
    case 1:
        scr45_UIStageOctavio(_scoreDraw);
        break;
    
    case 2:
        scr45_UIStageEngle(_scoreDraw);
        break;
    
    case 3:
        scr45_UIStageGuin(_scoreDraw);
        break;
    
    case 4:
        scr45_UIStageHux(_scoreDraw);
        break;
    
    case 5:
        scr45_UIStageRescue();
        break;
}

if ((state > 0 && state <= 5) || (state > 10 && state <= 20) || (state > 30 && state <= 40) || state == 100 || state == -99)
{
    if (modeTransition > 0)
    {
        modeTransition -= 16;
        
        for (var i = 0; i < 216; i += 16)
        {
            var _x1 = camera_get_view_x(view_get_camera(0));
            var _y1 = camera_get_view_y(view_get_camera(0)) + i;
            var _x2 = (_x1 + ((modeTransition div 32) * 32)) - ((i + ((modeTransition div 64) * 64)) % 48) - (i % 64) - 1;
            var _y2 = (_y1 + 16) - 1;
            draw_rectangle_color(_x1, _y1, _x2, _y2, c_black, c_black, c_black, c_black, 0);
        }
    }
    else if (modeTransition < 0)
    {
        modeTransition += 16;
        
        for (var i = 0; i < 216; i += 16)
        {
            var _x1 = camera_get_view_x(view_get_camera(0)) - ((modeTransition div 32) * 32) - ((i + ((modeTransition div 64) * 64)) % 64) - (i % 64);
            var _y1 = camera_get_view_y(view_get_camera(0)) + i;
            var _x2 = (camera_get_view_x(view_get_camera(0)) + 384) - modeTransition - 1;
            var _y2 = (_y1 + 16) - 1;
            draw_rectangle_color(_x1, _y1, _x2, _y2, c_black, c_black, c_black, c_black, 0);
        }
    }
    
    if (modeTransition > 416 && state != -99)
    {
        scrSetFont(global.fontTall);
        
        if (state == 32)
            scrDrawTextCentered(scrString("mission5_name"), camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)) + 108, 8, 384);
        else if (state == 33)
            scrDrawTextCentered(scrString("mission6_name"), camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)) + 108, 8, 384);
        else if (state == 34)
            scrDrawTextCentered(scrString("mission7_name"), camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)) + 108, 8, 384);
        
        scrSetFont(global.fontDefault);
    }
    
    modeTransition = (modeTransition div 16) * 16;
}
