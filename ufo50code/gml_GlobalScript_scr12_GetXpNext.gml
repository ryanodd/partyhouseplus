function scr12_GetXpNext(arg0)
{
    if (arg0 >= 50)
        return 999999;
    else
        return ceil(25 * arg0 * arg0 * (arg0 / 5));
}
