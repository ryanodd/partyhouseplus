if (!verify(o03_Mas))
    exit;

var xv = camera_get_view_x(view_get_camera(0));
var yv = camera_get_view_y(view_get_camera(0));

if (phase == 0)
    exit;

if (phase >= 10)
{
    if (phase == 11)
        draw_sprite(s03_cutEnd, endStyle, xv + 48, yv + 48);
    
    exit;
}

if (phase == 1)
    draw_sprite(ufoSIndex, ufoIIndex, ufoX, ufoY);

draw_rectangle_color(x, y, x + wid, y + 216, col, col, col, col, 0);
draw_rectangle_color(x + 384, y, (x + 384) - wid, y + 216, col, col, col, col, 0);

if (phase >= 3)
{
    draw_sprite(s03_cutMid, o03_Mas.currWorld, xv + 160, yv + 64);
    
    if (global.cheatID == 1)
        draw_sprite(s03_cutMid, 0, xv + 160, yv + 64);
    
    draw_sprite(s03_FrameA, 0, xv + 112, yv + 48);
    
    if (global.cheatID == 1)
        stageString = scrString("cheat_mode");
    
    draw_text_bg_centered(xv + 192, yv + 48, " " + string_even(stageString, 2) + " ", 0, 8, 8, false);
    var clearLength = string_length(scrStringEven("level_end_clear", 2));
    draw_sprite(s03_ClearStar, 0, (xv + 192) - (4 * clearLength) - 16, yv + 56);
    draw_sprite(s03_ClearStar, 0, xv + 192 + (4 * clearLength) + 8, yv + 56);
    draw_text_centered(xv + 192, yv + 56, scrStringEven("level_end_clear", 2), 8);
}

if (phase >= 4)
{
    draw_text(xv + 128, yv + 120, scrString("level_end_time"));
    draw_text(xv + 128, yv + 136, scrString("level_end_score"));
    
    if (global.cheatID != 1)
        draw_text(xv + 128, yv + 152, scrString("level_end_coffee"));
    
    draw_text(xv + 216, yv + 120, timeString);
    draw_text(xv + 216, yv + 136, scoreString);
    
    for (var i = 0; i < 8; i++)
    {
        var cimg = 0;
        
        if (coffeeNum <= i)
            cimg = 1;
        
        if (global.cheatID != 1)
            draw_sprite(s03_HudCoffee, cimg, (xv + 248) - (8 * i), yv + 152);
    }
}

if (phase == 5)
{
    if (cdraw == 1)
        scrDrawTextInput(xv + 192, yv + 192, scrString("press_fire"), 0, 0, 2);
}

if (phase == 6)
    draw_clear_alpha(c_black, 1);
