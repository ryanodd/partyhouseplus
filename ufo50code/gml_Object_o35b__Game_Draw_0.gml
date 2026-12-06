viewx = camera_get_view_x(view_get_camera(0));
viewy = camera_get_view_y(view_get_camera(0));

if (state == -2)
{
    draw_set_font(global.fontTall);
    scrDrawTextCentered(scrStringManual("game_51_gods_combat_mode", 0), camera_get_view_x(view_get_camera(0)), (camera_get_view_y(view_get_camera(0)) + 108) - 8, 8, 384);
    draw_set_font(global.fontDefault);
}
else if (state == -3)
{
    draw_set_font(global.fontTall);
    scrDrawTextCentered(scrStringManual("game_51_gods_end_combat", 0), camera_get_view_x(view_get_camera(0)), (camera_get_view_y(view_get_camera(0)) + 108) - 8, 8, 384);
    draw_set_font(global.fontDefault);
}
else if (state == 2)
{
    tx = viewx + 8;
    ty = viewy + 8;
    
    if (currChar != -1 && instance_exists(currChar))
    {
        draw_sprite(s35b_CombatFrame, 0, tx, ty);
        draw_sprite(s35b_Portraits, currChar.portraitNum, tx + 6, ty + 6);
        scrDrawTextCentered(currChar.name, tx + 4, ty + 52, 8, 52);
        scrDrawTextCentered(string(floor((currChar.hp / currChar.hpMax) * 100)) + "%", tx + 4, ty + 66, 8, 52);
        draw_set_color(#E03C32);
        
        for (i = 0; i < currChar.ap; i++)
            draw_rectangle(tx + 7 + (i * 5), ty + 114, tx + 7 + (i * 5) + 3, ty + 114 + 5, false);
        
        draw_set_color(c_white);
    }
}

if (state == 0 && instance_exists(o35b__Player))
    draw_text(viewx, viewy + 8, scrStringManual("game_51_gods_title", 0) + ": " + string(floor(o35b__Player.x)) + "," + string(floor(o35b__Player.y)));
