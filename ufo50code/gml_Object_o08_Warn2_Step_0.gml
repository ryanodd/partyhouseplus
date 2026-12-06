scr08_perspective();
depth = 1;

if (state == 0)
{
    siz -= 2;
    
    for (var i = 0; i < 4; i++)
    {
        xx[i] = lengthdir_x(siz, 45 + (90 * i));
        yy[i] = lengthdir_y(siz, 45 + (90 * i));
    }
    
    if (siz == 16)
        state++;
}
