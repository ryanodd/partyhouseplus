scrFillScreen(0);

if (verify(o47_Player) && verify(o47_Control))
{
    if (o47_Player.pscore >= o47_Control.CHERRY_GOAL)
        draw_sprite(s47_EndingCherry, cherryStarsToggle, camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)));
}

scenetimer += 1;

if (scenetimer >= scenetime[sceneindex])
{
    if (sceneindex < scenemax)
        sceneindex += 1;
    
    scenetimer = 0;
}

draw_sprite(s47_EndingCut, scenecut[sceneindex], room_width / 2, (room_height / 2) - 16);
draw_set_color(c_white);
textx = room_width / 2;
texty = ((room_height / 2) + 48) - 8;

switch (floor(sceneindex))
{
    case 0:
        break;
    
    case 1:
        break;
    
    case 2:
        break;
    
    case 3:
        break;
    
    case 4:
        break;
    
    case 5:
        break;
    
    case 6:
        scrStringDrawCE(textx, texty, "ending_text_1", 2);
        break;
    
    case 7:
        break;
    
    case 8:
        scrStringDrawCE(textx, texty, "ending_text_2", 2);
        break;
    
    case 9:
        scrStringDrawCE(textx, texty, "ending_text_2", 2);
        scrStringDrawCE(textx, texty + 16, "ending_text_3", 2);
        break;
    
    case 10:
        break;
    
    case 11:
        break;
    
    case 12:
        break;
    
    case 13:
        break;
    
    case 14:
        scrStringDrawCE(textx, room_height / 2, "ending_text_4", 2);
        break;
    
    case 15:
        break;
    
    case 16:
        creditstartimer += 1;
        
        if (creditstartimer)
            credity -= 0.25;
        
        var numCreditLines = 44;
        scrStringDrawCE(textx, credity, "credits_title", 4);
        
        for (var i = 0; i < numCreditLines; i++)
            draw_text_ce(textx, true_round(credity + 80 + (8 * i)), scrStringManual("game_credits_47_" + string(i + 1), 0), 4);
        
        if (credity < (-1 * (80 + (8 * numCreditLines) + 80)))
            scrStringDrawCE(textx, room_height / 2, "thank_you", 4);
}
