if (state == 0)
{
    if (global.g19_doorOpen[num])
        state++;
}
else if (state == 1)
{
    if (t++ == 16)
        t = 0;
}
