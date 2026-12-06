draw_self();

for (i = 0; i < 8; i++)
{
    if (t[i] > 150)
    {
        if ((t[i] % 3) == 0)
        {
            odir = rot + (i * 45);
            xo = round(x + lengthdir_x(72, odir));
            yo = round(y + lengthdir_y(72, odir));
            draw_sprite(s38_Bullet13, 0, xo, yo);
        }
    }
}
