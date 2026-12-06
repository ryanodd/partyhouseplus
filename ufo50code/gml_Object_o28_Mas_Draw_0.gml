var xv = camera_get_view_x(view_get_camera(0));
var yv = camera_get_view_y(view_get_camera(0));
draw_set_color(c_white);

if (setup == 50)
{
    scrStringDrawCenterAltExt(xv + 192, yv + 32, "select_racer", 0, 16, 4);
    
    if (global.language == global.LANG_JAPANESE)
    {
        if (naviSel[0] == 0)
            draw_sprite(s28_Pointer, 4, xv + 104 + (40 * navi[0]), yv + 96);
        else
            draw_sprite(s28_Pointer, 6, xv + 104 + (40 * navi[0]), yv + 96);
    }
    else if (naviSel[0] == 0)
    {
        draw_sprite(s28_Pointer, 0, xv + 104 + (40 * navi[0]), yv + 96);
    }
    else
    {
        draw_sprite(s28_Pointer, 2, xv + 104 + (40 * navi[0]), yv + 96);
    }
    
    if (multip)
    {
        if (global.language == global.LANG_JAPANESE)
        {
            if (naviSel[1] == 0)
                draw_sprite(s28_Pointer, 5, xv + 104 + (40 * navi[1]), yv + 96);
            else
                draw_sprite(s28_Pointer, 7, xv + 104 + (40 * navi[1]), yv + 96);
        }
        else if (naviSel[1] == 0)
        {
            draw_sprite(s28_Pointer, 1, xv + 104 + (40 * navi[1]), yv + 96);
        }
        else
        {
            draw_sprite(s28_Pointer, 3, xv + 104 + (40 * navi[1]), yv + 96);
        }
    }
    
    for (var i = 0; i < 6; i++)
    {
        var ydo = 0;
        
        if (i == navi[0] || i == navi[1])
            ydo = -8;
        
        draw_sprite(s28_CharSelect, i, xv + 80 + (40 * i), yv + 128 + ydo);
    }
    
    exit;
}

if (setup == 60)
{
    draw_sprite(bg28_Cuts, 0, xv, yv);
    
    for (var i = 0; i < 96; i++)
    {
        if (crowd[i] != 0)
        {
            var ii = floor(i / 24);
            var xc = (xv + (16 * i)) - (384 * ii);
            
            if ((ii % 2) == 0)
                xc += 8;
            
            var yc = yv + 48 + (16 * ii);
            var ic = ((crowd[i] - 1) * 2) + iCrowd[i];
            draw_sprite(s28_Crowd, ic, xc, yc);
        }
    }
    
    for (var i = 0; i < 6; i++)
    {
        var xUfo = (xv + xUfoCuts) - (64 * i);
        var yUfo = yv + 108 + round(dsin(sinUfoCuts + (90 * i)) * 10);
        draw_sprite(s28_Ufo_CutsShadow, 0, xUfo + 8, (yv + 192) - 8);
        draw_sprite(s28_Ufo_Cuts, iUfoCuts[i], xUfo, yUfo);
    }
}

if (setup == 4)
{
    var rStr = scrStringVal("race_x_of_8", string_replace_all(string_format(currStage + 1, 2, 0), " ", "0"));
    scrSetFont(global.fontTall);
    draw_text(xv + 32, yv + 0, rStr);
    scrSetFont(global.fontDefault);
    
    if (countdown < 3)
        draw_sprite(s28_Countdown, countdown, xv + 176, yv + 96);
    
    exit;
}
else if (setup == 16 || setup == 18 || setup == 19)
{
    scrDrawMenuBorder(xv + 136, yv + 48, 112, 24);
    scrDrawMenuBorder(xv + 136, yv + 72, 112, 120);
    
    if (setup == 16)
        scrStringDrawCenterAltExt(xv + 192, yv + 56, "race_x", string_replace_all(string_format(currStage + 1, 2, 0), " ", "0"), 12, 4);
    else if (currStage < 7 || setup == 18)
        scrStringDrawCenterAltExt(xv + 192, yv + 56, "ranking", 0, 12, 4);
    else
        scrStringDrawCenterAltExt(xv + 192, yv + 56, "final_result", 0, 12, 4);
    
    if (setup == 16)
    {
        for (var i = 0; i < 6; i++)
        {
            draw_text(xv + 152, yv + 88 + (16 * i), i + 1);
            draw_sprite(sUfo[ds_grid_get(dsRank, 0, i).myId], 1, xv + 168, yv + 91 + (16 * i));
            
            if (global.language == global.LANG_JAPANESE)
            {
                if (ds_grid_get(dsRank, 0, i).myId == playerSel[0])
                    draw_sprite(s28_PSign, 2, xv + 184, yv + 91 + (16 * i));
                else if (ds_grid_get(dsRank, 0, i).myId == playerSel[1])
                    draw_sprite(s28_PSign, 3, xv + 184, yv + 91 + (16 * i));
            }
            else if (ds_grid_get(dsRank, 0, i).myId == playerSel[0])
            {
                draw_sprite(s28_PSign, 0, xv + 184, yv + 91 + (16 * i));
            }
            else if (ds_grid_get(dsRank, 0, i).myId == playerSel[1])
            {
                draw_sprite(s28_PSign, 1, xv + 184, yv + 91 + (16 * i));
            }
            
            var uScore = pointPos[5 - i];
            uScore = string_format(uScore, 2, 0);
            uScore = string_replace(uScore, " ", "0");
            draw_text(xv + 216, yv + 88 + (16 * i), uScore);
        }
    }
    else
    {
        for (var i = 0; i < 6; i++)
        {
            var dufo = ds_grid_get(dsScore, 0, i);
            
            if (ds_grid_value_y(dsScorePrev, 0, 0, 0, 5, dufo) > ds_grid_value_y(dsScore, 0, 0, 0, 5, dufo))
                draw_sprite(s28_RankArrow, 0, xv + 144, yv + 88 + (16 * i));
            else if (ds_grid_value_y(dsScorePrev, 0, 0, 0, 5, dufo) < ds_grid_value_y(dsScore, 0, 0, 0, 5, dufo))
                draw_sprite(s28_RankArrow, 1, xv + 144, yv + 88 + (16 * i));
            
            if (setup == 19 && currStage == 7)
            {
                if (i < 3)
                    draw_sprite(s28_Trophy, i, xv + 144, yv + 80 + (16 * i));
            }
            
            draw_text(xv + 152, yv + 88 + (16 * i), i + 1);
            draw_sprite(sUfo[ds_grid_get(dsScore, 0, i)], 1, xv + 168, yv + 91 + (16 * i));
            
            if (global.language == global.LANG_JAPANESE)
            {
                if (ds_grid_get(dsScore, 0, i) == playerSel[0])
                    draw_sprite(s28_PSign, 2, xv + 184, yv + 91 + (16 * i));
                else if (ds_grid_get(dsScore, 0, i) == playerSel[1])
                    draw_sprite(s28_PSign, 3, xv + 184, yv + 91 + (16 * i));
            }
            else if (ds_grid_get(dsScore, 0, i) == playerSel[0])
            {
                draw_sprite(s28_PSign, 0, xv + 184, yv + 91 + (16 * i));
            }
            else if (ds_grid_get(dsScore, 0, i) == playerSel[1])
            {
                draw_sprite(s28_PSign, 1, xv + 184, yv + 91 + (16 * i));
            }
            
            if (setup == 18)
            {
                uScore = ds_grid_get(dsScore, 2, i);
                uScore = string_format(uScore, 2, 0);
                uScore = string_replace(uScore, " ", "0");
                
                if (uScore == "00")
                    draw_set_color(global.palette[29]);
                
                draw_text(xv + 192, yv + 88 + (16 * i), uScore);
                draw_set_color(global.palette[0]);
            }
            
            var uScore = ds_grid_get(dsScore, 1, i);
            uScore = string_format(uScore, 2, 0);
            uScore = string_replace(uScore, " ", "0");
            draw_text(xv + 216, yv + 88 + (16 * i), uScore);
        }
    }
}
else if (setup == 30)
{
    draw_clear_alpha(cb, 1);
}
else if (setup == 90)
{
    draw_clear_alpha(cb, 1);
    scrSetFont(global.fontTall);
    scrStringDrawCenterAltExt(camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 16, "congratulations", 0, 42, 4);
    scrSetFont(global.fontDefault);
    
    if (winState == 0)
    {
        draw_sprite(s28_Win, 0, camera_get_view_x(view_get_camera(0)) + 144, camera_get_view_y(view_get_camera(0)) + 64);
        draw_sprite(s28_CharSelect, winnerChar, camera_get_view_x(view_get_camera(0)) + 176, camera_get_view_y(view_get_camera(0)) + 96);
        scrStringDrawWrap(camera_get_view_x(view_get_camera(0)) + 88, camera_get_view_y(view_get_camera(0)) + 160, "you_are_the_champion", 8, 208);
        scrStringDrawWrap(camera_get_view_x(view_get_camera(0)) + 88, camera_get_view_y(view_get_camera(0)) + 184, "see_you_next_time", 8, 208);
    }
    else if (winState == 1)
    {
        draw_sprite(s28_WinB, 0, camera_get_view_x(view_get_camera(0)) + 128, camera_get_view_y(view_get_camera(0)) + 32);
        draw_sprite(s28_CharSelect, winnerChar, camera_get_view_x(view_get_camera(0)) + 176, camera_get_view_y(view_get_camera(0)) + 96);
        scrStringDrawWrap(camera_get_view_x(view_get_camera(0)) + 96, camera_get_view_y(view_get_camera(0)) + 184, "most_celebrated_racer", 8, 192);
    }
    
    exit;
}
else if (setup == 95)
{
    draw_clear_alpha(cb, 1);
    exit;
}

if (setup == 20)
    exit;

for (var i = 0; i < uCount; i++)
{
    var ufodraw = ds_grid_get(dsRank, 0, i);
    
    if (instance_exists(ufodraw))
    {
        if (ufodraw.inGoal)
            draw_sprite(s28_FlagIcon, 0, xv + 16, yv + (16 * i));
        else
            draw_text(xv + 16, yv + 4 + (16 * i), 8 - ufodraw.lap);
        
        draw_sprite(sUfo[ufodraw.myId], 1, xv + 8, yv + 8 + (16 * i));
    }
}
