var xv = camera_get_view_x(view_get_camera(0));
var yv = camera_get_view_y(view_get_camera(0));
var cb = 0;

if (state == 10 || state == 11 || state == 152 || state == 153 || state == 154)
    draw_clear(cb);

if (state == 20 || state == 21)
{
    draw_clear(cb);
    
    if (step <= 2)
        draw_sprite(cutsImg, step, xv + 96, yv + 64);
    else if (step <= 5)
        draw_sprite(cutsImg, 5 - step, xv + 96, yv + 64);
}
else if (state == 50)
{
    var xr = lvSpawnXa[global.g11_level];
    var yr = lvSpawnYa[global.g11_level];
    var ts = 16 * transSiz;
    draw_rectangle_color(xv, yv, xr - 17 - ts, yv + 216, cb, cb, cb, cb, 0);
    draw_rectangle_color(xr + 32 + ts, yv, xr + 384, yv + 216, cb, cb, cb, cb, 0);
    draw_rectangle_color(xv, yv, xv + 384, yr - 17 - ts, cb, cb, cb, cb, 0);
    draw_rectangle_color(xv, yr + 32 + ts, xv + 384, yv + 216, cb, cb, cb, cb, 0);
    
    if (step < 3)
    {
        for (var i = 0; i < 6; i++)
        {
            var yf = yv + 24 + (32 * i);
            
            if ((xv + xFish[i]) >= (xr + 32) || (xv + xFish[i]) <= (xr - 32) || yf <= (yr - 16) || yf >= (yr + 32))
                draw_sprite(s11_ReviveFish, iFish[i], round(xv + xFish[i]), yf);
        }
        
        if (xr < (xv + 192))
        {
            if (pImg < 3)
                draw_sprite(s11_PlayerRevive, pImg, xr, yr);
            else
                draw_sprite(s11_PlayerIdle, 0, xr + 8, yr + 8);
        }
        else if (pImg < 3)
        {
            draw_sprite_ext(s11_PlayerRevive, pImg, xr + 16, yr, -1, 1, 0, c_white, 1);
        }
        else
        {
            draw_sprite_ext(s11_PlayerIdle, 0, xr + 8, yr + 8, -1, 1, 0, c_white, 1);
        }
        
        if (global.numPlayers == 2)
        {
            if (xr < (xv + 192))
            {
                if (pImg < 3)
                    draw_sprite(s11_Player2Revive, pImg, xr - 16, yr);
                else
                    draw_sprite(s11_Player2Idle, 0, (xr + 8) - 16, yr + 8);
            }
            else if (pImg < 3)
            {
                draw_sprite_ext(s11_Player2Revive, pImg, (xr + 16) - 16, yr, -1, 1, 0, c_white, 1);
            }
            else
            {
                draw_sprite_ext(s11_Player2Idle, 0, (xr + 8) - 16, yr + 8, -1, 1, 0, c_white, 1);
            }
        }
    }
}
else if (state == 151)
{
    if ((t >= 24 && (t % 8) < 4) || t > 90)
        draw_sprite(s11_Egg, endType, (xv + 192) - 16, yv + 128);
}
else if (state == 153)
{
    draw_sprite(s11_cutsEnd, endType, xv + 96, yv + 104);
    draw_text_ext(xv + 88, yv + 24, endText[endType], 8, 240);
    
    if (global.g11_metaTrigger)
    {
        scrSetFont(global.fontDefault);
        draw_set_color(global.palette[29]);
        draw_text_ce(xv + 192, yv + 200, scrStringManual("game_meta_message_11", 0), 2);
        draw_set_color(c_white);
    }
}
