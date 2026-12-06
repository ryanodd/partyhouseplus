if (sprite_index == s01_DarkKnightAttack)
{
    if (scrOnScreenEx(0))
        scrSfx(sfx_magic02, 50, false, false);
    
    image_speed = 0.2;
    sprite_index = s01_DarkKnightAttack2;
    state = 2;
    
    if (faceLeft)
    {
        var obj = instance_create(x - 16, y + 8, o01_DarkSlash);
        obj.direction = 180;
        obj.speed = 3;
        obj.image_xscale = -1;
    }
    else
    {
        var obj = instance_create(x + 16, y + 8, o01_DarkSlash);
        obj.direction = 0;
        obj.speed = 3;
    }
}
