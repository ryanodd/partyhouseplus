var _intro = false;

with (o23_Mas)
{
    if (state == STATE_STAGE_INTRO)
        _intro = true;
}

if (_intro)
{
    pdraw = true;
    
    if ((++t % 4) == 0)
        img = ++img % 5;
}
else
{
    pdraw = false;
}
