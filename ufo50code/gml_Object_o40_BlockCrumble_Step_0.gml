if (instance_place(x, y - 1, oPlayer))
{
    crumble++;
    
    if (crumble == 60)
    {
        scrSfx(sfx_crack00, 48);
        image_index = 1;
    }
    
    if (crumble >= 120)
        instance_destroy();
}
