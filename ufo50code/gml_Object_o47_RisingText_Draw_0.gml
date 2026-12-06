scrSetFont(global.fontDefault);
sw = string_width(text) / 2;

while ((xx - sw) < 8)
{
    xx += 1;
    xsp = 0;
}

while ((xx + sw) > (room_width - 8))
{
    xx -= 1;
    xsp = 0;
}

while (yy < 8)
{
    yy += 1;
    ysp = 0;
}

while (yy > (room_height - 8))
{
    yy += 1;
    ysp = 0;
}

textcol = textcolor;
draw_set_color(textcolor);

if (textflash != -1)
{
    if (textflashtimer)
    {
        draw_set_color(textflash);
        textcol = textflash;
        
        if (textflashtimer > 3)
            textflashtimer = -3;
    }
    
    textflashtimer += 1;
}

draw_set_valign(fa_middle);

if (!flash)
{
    draw_set_color(textcol);
    draw_text_ce(xx, yy, text, 4);
}

draw_set_valign(fa_top);
step += 1;

if (step >= stepinterval)
{
    yy += ysp;
    xx += xsp;
    ysp *= 0.9;
    xsp *= 0.9;
    
    if (flashing)
    {
        if (abs(flash) != 1)
            flash -= sign(flash);
        else
            flash *= -1;
    }
    
    if (yy <= (ystart - 32))
        yy = ystart - 32;
    
    step = 0;
}

x = round(xx);
y = round(yy);
scrSetFont(global.fontDefault);
