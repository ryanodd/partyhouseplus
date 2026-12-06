if (dFlash > 0)
{
    if ((dFlash % 3) > 1)
        draw_self();
    
    dFlash--;
    exit;
}

draw_self();
