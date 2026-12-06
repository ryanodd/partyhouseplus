scrFontDefault();

if (state == -3 || state == -31)
{
    scrSetFont(global.fontNoShadow);
    draw_set_color(c_black);
    scrDrawTextCenteredPoint(mapName, 1776, 80, 8);
    draw_text(1728, 96, scrStringLimit("map", 8) + ":");
    draw_set_color(#64A4A4);
    draw_text(1728, 112, scrStringLimit("ants", 8) + ":");
    draw_text(1728, 120, scrStringLimit("queens", 8) + ":");
    draw_set_color(#E03C32);
    draw_text(1728, 128, scrStringLimit("ants", 8) + ":");
    draw_text(1728, 136, scrStringLimit("queens", 8) + ":");
    draw_set_color(c_black);
    var size = "1X1";
    var blueAnts = "1";
    var blueQueens = "1";
    var redAnts = "2";
    var redQueens = "1";
    
    if (mapIndex == 0)
    {
        size = "1X1";
        blueAnts = "1";
        blueQueens = "1";
        redAnts = "2";
        redQueens = "1";
    }
    else if (mapIndex == 1)
    {
        size = "1X1";
        blueAnts = "11";
        blueQueens = "0";
        redAnts = "10";
        redQueens = "0";
    }
    else if (mapIndex == 2)
    {
        size = "1X1";
        blueAnts = "3";
        blueQueens = "1";
        redAnts = "2";
        redQueens = "1";
    }
    else if (mapIndex == 3)
    {
        size = "2X1";
        blueAnts = "1";
        blueQueens = "1";
        redAnts = "6";
        redQueens = "2";
    }
    else if (mapIndex == 4)
    {
        size = "1X2";
        blueAnts = "6";
        blueQueens = "2";
        redAnts = "8";
        redQueens = "2";
    }
    else if (mapIndex == 5)
    {
        size = "1X2";
        blueAnts = "3";
        blueQueens = "1";
        redAnts = "6";
        redQueens = "1";
    }
    else if (mapIndex == 6)
    {
        size = "1X1";
        blueAnts = "8";
        blueQueens = "0";
        redAnts = "11";
        redQueens = "1";
    }
    else if (mapIndex == 7)
    {
        size = "2X2";
        blueAnts = "4";
        blueQueens = "2";
        redAnts = "11";
        redQueens = "2";
    }
    else if (mapIndex == 8)
    {
        size = "2X2";
        blueAnts = "2";
        blueQueens = "1";
        redAnts = "5";
        redQueens = "2";
    }
    else if (mapIndex == 9)
    {
        size = "2X3";
        blueAnts = "4";
        blueQueens = "2";
        redAnts = "9";
        redQueens = "4";
    }
    else if (mapIndex == 10)
    {
        size = "1X2";
        blueAnts = "2";
        blueQueens = "1";
        redAnts = "4";
        redQueens = "2";
    }
    else if (mapIndex == 11)
    {
        size = "1X2";
        blueAnts = "2";
        blueQueens = "1";
        redAnts = "11";
        redQueens = "2";
    }
    else if (mapIndex == 12)
    {
        size = "1X1";
        blueAnts = "1";
        blueQueens = "1";
        redAnts = "5";
        redQueens = "1";
    }
    
    draw_text(1800, 96, size);
    draw_set_color(global.palette[5]);
    draw_text(1800, 112, blueAnts);
    draw_text(1800, 120, blueQueens);
    draw_set_color(global.palette[9]);
    draw_text(1800, 128, redAnts);
    draw_text(1800, 136, redQueens);
    scrSetFont(global.fontDefault);
    draw_set_color(c_white);
}
else if (state == 0)
{
    if (dispMapNameCount > 0)
    {
        scrSetFont(global.fontTall);
        scrDrawTextCentered(mapName, camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)) + 16, 8, 384);
        scrSetFont(global.fontDefault);
    }
}
else if (state == 1)
{
    for (var p = 0; p <= 1; p++)
    {
        var player, textOffset;
        
        if (p == 0)
        {
            player = o25_Player;
            textOffset = -80;
        }
        else if (p == 1)
        {
            player = o25_PlayerR;
            textOffset = 80;
        }
        
        with (player)
        {
            if (menuOn)
            {
                var spacing = 16;
                var offset = 24;
                
                if (sel == MENU_MAKE_WORKERS)
                {
                    draw_sprite(s25_Actions, (MENU_MAKE_WORKERS * 2) + 1, x, y - offset);
                    draw_sprite(s25_Actions, MENU_MAKE_SOLDIERS * 2, x, y - offset - spacing);
                    draw_sprite(s25_Actions, MENU_SURRENDER * 2, x, y - offset - (2 * spacing));
                }
                else if (sel == MENU_MAKE_SOLDIERS)
                {
                    draw_sprite(s25_Actions, MENU_MAKE_WORKERS * 2, x, y - offset);
                    draw_sprite(s25_Actions, (MENU_MAKE_SOLDIERS * 2) + 1, x, y - offset - spacing);
                    draw_sprite(s25_Actions, MENU_SURRENDER * 2, x, y - offset - (2 * spacing));
                }
                else if (sel == MENU_SURRENDER)
                {
                    draw_sprite(s25_Actions, MENU_MAKE_WORKERS * 2, x, y - offset);
                    draw_sprite(s25_Actions, MENU_MAKE_SOLDIERS * 2, x, y - offset - spacing);
                    draw_sprite(s25_Actions, (MENU_SURRENDER * 2) + 1, x, y - offset - (2 * spacing));
                }
                else
                {
                    draw_sprite(s25_Actions, MENU_MAKE_WORKERS * 2, x, y - offset);
                }
                
                if (sel == MENU_HOLD)
                {
                    draw_sprite(s25_Actions, (MENU_HOLD * 2) + 1, x - offset, y);
                    draw_sprite(s25_Actions, MENU_SOLDIER_HOLD * 2, x - offset - spacing, y);
                }
                else if (sel == MENU_SOLDIER_HOLD)
                {
                    draw_sprite(s25_Actions, MENU_HOLD * 2, x - offset, y);
                    draw_sprite(s25_Actions, (MENU_SOLDIER_HOLD * 2) + 1, x - offset - spacing, y);
                }
                else
                {
                    draw_sprite(s25_Actions, MENU_HOLD * 2, x - offset, y);
                }
                
                if (sel == MENU_FOLLOW)
                {
                    draw_sprite(s25_Actions, (MENU_FOLLOW * 2) + 1, x + offset, y);
                    draw_sprite(s25_Actions, MENU_SOLDIER_FOLLOW * 2, x + offset + spacing, y);
                }
                else if (sel == MENU_SOLDIER_FOLLOW)
                {
                    draw_sprite(s25_Actions, MENU_FOLLOW * 2, x + offset, y);
                    draw_sprite(s25_Actions, (MENU_SOLDIER_FOLLOW * 2) + 1, x + offset + spacing, y);
                }
                else
                {
                    draw_sprite(s25_Actions, MENU_FOLLOW * 2, x + offset, y);
                }
                
                if (sel == MENU_INSTINCT)
                {
                    draw_sprite(s25_Actions, (MENU_INSTINCT * 2) + 1, x, y + offset);
                    draw_sprite(s25_Actions, MENU_SOLDIER_INSTINCT * 2, x, y + offset + spacing);
                }
                else if (sel == MENU_SOLDIER_INSTINCT)
                {
                    draw_sprite(s25_Actions, MENU_INSTINCT * 2, x, y + offset);
                    draw_sprite(s25_Actions, (MENU_SOLDIER_INSTINCT * 2) + 1, x, y + offset + spacing);
                }
                else
                {
                    draw_sprite(s25_Actions, MENU_INSTINCT * 2, x, y + offset);
                }
                
                var high;
                
                if (player.y > (camera_get_view_y(view_get_camera(0)) + 120))
                    high = true;
                else
                    high = false;
                
                var str = "";
                
                if (sel == MENU_SURRENDER)
                    str = scrString("surrender");
                else if (sel == MENU_HOLD)
                    str = scrString("hold");
                else if (sel == MENU_FOLLOW)
                    str = scrString("follow");
                else if (sel == MENU_INSTINCT)
                    str = scrString("instinct");
                else if (sel == MENU_SOLDIER_FOLLOW)
                    str = scrString("soldier_follow");
                else if (sel == MENU_MAKE_WORKERS)
                    str = scrString("make_workers");
                else if (sel == MENU_MAKE_SOLDIERS)
                    str = scrString("make_soldiers");
                else if (sel == MENU_SOLDIER_HOLD)
                    str = scrString("soldier_hold");
                else if (sel == MENU_SOLDIER_INSTINCT)
                    str = scrString("soldier_instinct");
                
                scrSetFont(global.fontTall);
                draw_text_ce(camera_get_view_x(view_get_camera(0)) + 192 + (textOffset * other.versus), (camera_get_view_y(view_get_camera(0)) + 192) - (high * 184), str, 4);
                scrSetFont(global.fontDefault);
                
                if (sel == MENU_MAKE_WORKERS)
                {
                    draw_text_bg((camera_get_view_x(view_get_camera(0)) + 192 + (textOffset * other.versus)) - 16, (camera_get_view_y(view_get_camera(0)) + 208) - (high * 184), "(1 )", 0, 8, 8, false);
                    draw_sprite(s25_Food, 0, camera_get_view_x(view_get_camera(0)) + 192 + (textOffset * other.versus) + 4, (camera_get_view_y(view_get_camera(0)) + 212) - (high * 184));
                }
                
                if (sel == MENU_MAKE_SOLDIERS)
                {
                    draw_text_bg((camera_get_view_x(view_get_camera(0)) + 192 + (textOffset * other.versus)) - 16, (camera_get_view_y(view_get_camera(0)) + 208) - (high * 184), "(2 )", 0, 8, 8, false);
                    draw_sprite(s25_Food, 0, camera_get_view_x(view_get_camera(0)) + 192 + (textOffset * other.versus) + 4, (camera_get_view_y(view_get_camera(0)) + 212) - (high * 184));
                }
            }
        }
    }
    
    if (!instance_exists(o25_Player) && !versus && respawnCount[0] > 0 && substate == 0)
    {
        scrSetFont(global.fontTall);
        scrDrawTextCentered(scrStringVal("respawn_in_x", string(ceil(respawnCount[0] / 60))), camera_get_view_x(view_get_camera(0)), (camera_get_view_y(view_get_camera(0)) + 216) - 24, 8, 384);
        scrSetFont(global.fontDefault);
    }
}
else if (state == 2)
{
    scrSetFont(global.fontTall);
    scrDrawTextCenteredPoint(scrStringLimit("select_an_arena", 42), camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 16, 8);
    scrSetFont(global.fontDefault);
}

if (state == 1)
{
    if (substate == -1)
    {
        draw_set_colour(c_black);
        draw_rectangle(camera_get_view_x(view_get_camera(0)) + 112, camera_get_view_y(view_get_camera(0)) + 84, camera_get_view_x(view_get_camera(0)) + 200 + 72, camera_get_view_y(view_get_camera(0)) + 80 + 48, false);
        draw_set_colour(c_white);
        scrSetFont(global.fontTall);
        
        if (versus)
            scrDrawTextCentered(scrStringExt("red_ants_win", 0, 18, 4), camera_get_view_x(view_get_camera(0)), (camera_get_view_y(view_get_camera(0)) + 108) - 8, 8, 384);
        else
            scrDrawTextCentered(scrStringExt("mission_failed", 0, 18, 4), camera_get_view_x(view_get_camera(0)), (camera_get_view_y(view_get_camera(0)) + 108) - 8, 8, 384);
        
        scrSetFont(global.fontDefault);
    }
    else if (substate == 100)
    {
        draw_set_colour(c_black);
        draw_rectangle(camera_get_view_x(view_get_camera(0)) + 112, camera_get_view_y(view_get_camera(0)) + 84, camera_get_view_x(view_get_camera(0)) + 200 + 72, camera_get_view_y(view_get_camera(0)) + 80 + 48, false);
        draw_set_colour(c_white);
        scrSetFont(global.fontTall);
        
        if (versus)
            scrDrawTextCentered(scrStringExt("blue_ants_win", 0, 18, 4), camera_get_view_x(view_get_camera(0)), (camera_get_view_y(view_get_camera(0)) + 108) - 8, 8, 384);
        else
            scrDrawTextCentered(scrStringExt("mission_success", 0, 18, 4), camera_get_view_x(view_get_camera(0)), (camera_get_view_y(view_get_camera(0)) + 108) - 8, 8, 384);
        
        scrSetFont(global.fontDefault);
    }
}
