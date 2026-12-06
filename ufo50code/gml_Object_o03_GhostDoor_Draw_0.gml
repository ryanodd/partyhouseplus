draw_self();

if (state == 1)
{
    if ((t % 6) > 3)
        exit;
    
    draw_sprite(s03_eGhost, 0, xx[delay], yy[delay]);
}
