if (damaged == 1)
{
    if (tDamaged > 20 && (tDamaged % 6) > 2)
        draw_self();
}
else if (cFlash == 0)
{
    draw_self();
}
else
{
    scrSpriteColored(sprite_index, image_index, x, y, 1, 1, 16777215);
    cFlash = 0;
}

if (fireCharge == -1)
{
    draw_sprite(s46_pFireB2, global.halfTime, x + 11, y - 6);
    draw_sprite(s46_pFireB2, global.halfTime + 1, x + 11, y + 10);
}

if (photoX >= (camera_get_view_x(view_get_camera(0)) + 384))
    exit;

var _img = -1;

if (photoCharge < photoChargeMax)
{
    if (photoAimFlicker > 1)
        _img = 0;
}
else if (pFlash > 0)
{
    _img = 2;
    pFlash--;
}
else
{
    _img = 1;
}

if (_img != -1)
{
    if (num == 1)
        _img += 3;
    
    draw_sprite(s46_pAim, _img, photoX, photoY);
}
