function scr45_UIStageRescue()
{
    var _xview = camera_get_view_x(view_get_camera(0));
    var _yview = camera_get_view_y(view_get_camera(0));
    scrSetFont(global.fontTall);
    draw_set_halign(fa_right);
    draw_text((_xview + 384) - 8, _yview + 8, scrString("missionR_name"));
    
    if (global.cheatID == 1)
        draw_text((_xview + 384) - 8, _yview + 24, deaths + 2);
    
    draw_set_halign(fa_left);
    scrSetFont(global.fontDefault);
    
    if (modeTransition != 0)
        exit;
    
    with (o45_rescueEntity)
    {
        if (type == UnknownEnum.Value_2)
        {
            for (var i = 0; i < hpMax; i++)
            {
                if (i >= hp)
                    draw_sprite(s45_hpMark, 1, _xview + 8 + (i * 8), _yview + 80);
                else
                    draw_sprite(s45_hpMark, 0, _xview + 8 + (i * 8), _yview + 80);
            }
            
            var specialsX1 = _xview + 8;
            var specialsY1 = _yview + 100;
            var specialsX2 = _xview + 8;
            var specialsY2 = _yview + 120;
            var specialsX3 = _xview + 8;
            var specialsY3 = _yview + 140;
            scrDrawTextInput(specialsX1 + 16, specialsY1 + 8, "[2]", 0, 0, false);
            scrDrawTextInput(specialsX2 + 16, specialsY2 + 8, "[1]", 0, 0, false);
            draw_sprite(s45_rescueEquip, 16, specialsX3, specialsY3);
            
            with (o45_rescueEntity)
            {
                if (id != other.id && type != UnknownEnum.Value_2 && type != UnknownEnum.Value_0 && type != UnknownEnum.Value_1 && type != UnknownEnum.Value_8 && ((x == other.x && abs(y - other.y) == 1) || (y == other.y && abs(x - other.x) == 1)))
                {
                    draw_sprite(s45_rescueEquip, 17, specialsX3, specialsY3);
                    break;
                }
            }
            
            var special1Frame = sign(special_ready[0]);
            
            if ((specialCount % 60) > 30)
                special1Frame = 0;
            
            var special2Frame = sign(special_ready[1]);
            
            if ((specialCount % 60) > 30)
                special2Frame = 0;
            
            switch (subtype)
            {
                case "octavio":
                    draw_sprite(s45_Portrait, 4, _xview + 8, _yview + 8);
                    
                    if (special_ready[0] >= 0)
                    {
                        draw_sprite(s45_rescueEquip, special1Frame, specialsX2, specialsY2);
                    }
                    else
                    {
                        draw_sprite(s45_rescueEquip, 16, specialsX2, specialsY2);
                        draw_text(specialsX2 + 5, specialsY2 + 5, string(abs(special_ready[0])));
                    }
                    
                    if (special_ready[1] >= 0)
                    {
                        draw_sprite(s45_rescueEquip, 2 + special2Frame, specialsX1, specialsY1);
                    }
                    else
                    {
                        draw_sprite(s45_rescueEquip, 16, specialsX1, specialsY1);
                        draw_text(specialsX1 + 5, specialsY1 + 5, string(abs(special_ready[1])));
                    }
                    
                    break;
                
                case "guin":
                    draw_sprite(s45_Portrait, 6, _xview + 8, _yview + 8);
                    
                    if (special_ready[0] >= 0)
                    {
                        draw_sprite(s45_rescueEquip, 8 + special1Frame, specialsX2, specialsY2);
                    }
                    else
                    {
                        draw_sprite(s45_rescueEquip, 16, specialsX2, specialsY2);
                        draw_text(specialsX2 + 5, specialsY2 + 5, string(abs(special_ready[0])));
                    }
                    
                    if (special_ready[1] >= 0)
                    {
                        draw_sprite(s45_rescueEquip, 10 + sign(special_ready[1]), specialsX1, specialsY1);
                        
                        if (special_ready[1] > 0)
                            draw_text(specialsX1 + 16, specialsY1 + 1, string(special_ready[1] - 2));
                    }
                    else
                    {
                        draw_sprite(s45_rescueEquip, 16, specialsX1, specialsY1);
                        draw_text(specialsX1 + 5, specialsY1 + 5, string(abs(special_ready[1])));
                    }
                    
                    break;
                
                case "engle":
                    draw_sprite(s45_Portrait, 8, _xview + 8, _yview + 8);
                    
                    if (special_ready[0] >= 0)
                    {
                        draw_sprite(s45_rescueEquip, 4 + special_ready[0], specialsX2, specialsY2);
                    }
                    else
                    {
                        draw_sprite(s45_rescueEquip, 16, specialsX2, specialsY2);
                        draw_text(specialsX2 + 5, specialsY2 + 5, string(abs(special_ready[0])));
                    }
                    
                    if (special_ready[1] == 0 || special_ready[1] == 1)
                    {
                        draw_sprite(s45_rescueEquip, 6 - sign(special_ready[1]), specialsX1, specialsY1);
                    }
                    else if (special_ready[1] == 2)
                    {
                        draw_sprite(s45_rescueEquip, 6 + sign(special_ready[1]), specialsX1, specialsY1);
                    }
                    else if (special_ready[1] < -9)
                    {
                        draw_sprite(s45_rescueEquip, 2, specialsX1, specialsY1);
                    }
                    else
                    {
                        draw_sprite(s45_rescueEquip, 16, specialsX1, specialsY1);
                        draw_text(specialsX1 + 5, specialsY1 + 5, string(abs(special_ready[1])));
                    }
                    
                    break;
                
                case "huxley":
                    draw_sprite(s45_Portrait, 10, _xview + 8, _yview + 8);
                    
                    if (special_ready[0] >= 0)
                    {
                        draw_sprite(s45_rescueEquip, 12 + special_ready[0], specialsX2, specialsY2);
                    }
                    else
                    {
                        draw_sprite(s45_rescueEquip, 16, specialsX2, specialsY2);
                        draw_text(specialsX2 + 5, specialsY2 + 5, string(abs(special_ready[0])));
                    }
                    
                    if (special_ready[1] >= 0)
                    {
                        draw_sprite(s45_rescueEquip, 14 + special_ready[1], specialsX1, specialsY1);
                    }
                    else
                    {
                        draw_sprite(s45_rescueEquip, 16, specialsX1, specialsY1);
                        draw_text(specialsX1 + 5, specialsY1 + 5, string(abs(special_ready[1])));
                    }
                    
                    break;
            }
        }
    }
    
    var prisonerPortraitID = 0;
    
    if (instance_exists(o45_rescueController))
    {
        if (o45_rescueController.to_rescue == 0)
            prisonerPortraitID = 4;
        else if (o45_rescueController.to_rescue == 3)
            prisonerPortraitID = 6;
        else if (o45_rescueController.to_rescue == 6)
            prisonerPortraitID = 8;
        else
            prisonerPortraitID = 10;
        
        draw_sprite(s45_Portrait, prisonerPortraitID, (_xview + 384) - 72, (_yview + 216) - 76);
        draw_sprite(s45_Portrait, 26, (_xview + 384) - 72, (_yview + 216) - 76);
    }
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_8 = 8
}
