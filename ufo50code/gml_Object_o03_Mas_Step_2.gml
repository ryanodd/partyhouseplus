if (screenshake > 0)
{
    set_yview(scrChoose(-1, 1));
    screenshake--;
    
    if (screenshake == 0)
        set_yview(0);
}
