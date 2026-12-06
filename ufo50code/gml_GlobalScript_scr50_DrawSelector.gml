function scr50_DrawSelector(arg0, arg1, arg2)
{
    if (arg2 == 0)
        exit;
    
    draw_set_color(arg2);
    draw_rectangle(GRID_LEFT + (GRID_WIDTH * arg0), GRID_TOP + (GRID_HEIGHT * arg1), (GRID_LEFT + (GRID_WIDTH * arg0) + GRID_WIDTH) - 3, (GRID_TOP + (GRID_HEIGHT * arg1) + GRID_HEIGHT) - 3, true);
    draw_rectangle((GRID_LEFT + (GRID_WIDTH * arg0)) - 1, (GRID_TOP + (GRID_HEIGHT * arg1)) - 1, (GRID_LEFT + (GRID_WIDTH * arg0) + GRID_WIDTH) - 2, (GRID_TOP + (GRID_HEIGHT * arg1) + GRID_HEIGHT) - 2, true);
}
