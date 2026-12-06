draw_self();

if (phase > 0)
{
    if (trig[0])
        draw_sprite(s03_CirclerLight, 0, x + 10, y + 5);
    
    if (trig[1])
        draw_sprite(s03_CirclerLight, 0, x + 5, y);
    
    if (trig[2])
        draw_sprite(s03_CirclerLight, 0, x, y + 5);
    
    if (trig[3])
        draw_sprite(s03_CirclerLight, 0, x + 5, y + 10);
}
