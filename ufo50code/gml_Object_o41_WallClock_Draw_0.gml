if (!verify(o41_Game))
    exit;

scrSetFont(fontClock);
draw_set_color(c_white);

if (o41_Game.timeReversed)
{
    draw_self();
    draw_text(x + 2, y + 5, "5");
    draw_text(x + 6, y + 5, "12");
}
else if (room == rm41_Regular)
{
    draw_self();
    
    if (o41_Game.clockHour <= 12)
    {
        if (o41_Game.clockHour < 10)
            draw_text(x + 3, y + 5, string(o41_Game.clockHour));
        else if (o41_Game.clockHour == 10)
            draw_text(x - 1, y + 5, "10");
        else if (o41_Game.clockHour == 11)
            draw_text(x - 1, y + 5, "11");
        else if (o41_Game.clockHour == 12)
            draw_text(x - 1, y + 5, "12");
    }
    else if (o41_Game.clockHour > 12)
    {
        if (o41_Game.clockHour < 22)
            draw_text(x + 3, y + 5, string(o41_Game.clockHour - 12));
        else if (o41_Game.clockHour == 22)
            draw_text(x - 1, y + 5, "10");
        else if (o41_Game.clockHour == 23)
            draw_text(x - 1, y + 5, "11");
        else if (o41_Game.clockHour == 24)
            draw_text(x - 1, y + 5, "12");
    }
    
    if (o41_Game.clockMin > 9)
        draw_text(x + 8, y + 5, string(o41_Game.clockMin));
    else
        draw_text(x + 8, y + 5, "0" + string(o41_Game.clockMin));
}
else
{
    if (o41_Game.clockHour <= 12)
    {
        if (o41_Game.clockHour < 10)
            draw_text((x - 57) + 144, y - 1, string(o41_Game.clockHour));
        else if (o41_Game.clockHour == 10)
            draw_text(x - 57, y - 1, "10");
        else if (o41_Game.clockHour == 11)
            draw_text(x - 57, y - 1, "11");
        else if (o41_Game.clockHour == 12)
            draw_text(x - 57, y - 1, "12");
    }
    else if (o41_Game.clockHour > 12)
    {
        if (o41_Game.clockHour < 22)
            draw_text((x - 57) + 144, y - 1, string(o41_Game.clockHour - 12));
        else if (o41_Game.clockHour == 22)
            draw_text(x - 57, y - 1, "10");
        else if (o41_Game.clockHour == 23)
            draw_text(x - 57, y - 1, "11");
        else if (o41_Game.clockHour == 24)
            draw_text(x - 57, y - 1, "12");
    }
    
    if (o41_Game.clockMin > 9)
        draw_text(x + 288 + 16, y - 1, string(o41_Game.clockMin));
    else
        draw_text(x + 288 + 16, y - 1, "0" + string(o41_Game.clockMin));
}

scrSetFont(global.fontDefault);
