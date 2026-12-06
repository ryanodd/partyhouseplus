if (state == 1)
{
    if (t++ >= 20)
    {
        scrSfx(sfx_launch01, 60);
        t = 0;
        speed = 4;
        state++;
    }
}
