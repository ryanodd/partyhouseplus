var _blinkDraw = t <= 60 || (t % 6) < 3;

if (dad == o31_eGoon || dad == o31_eGrunt)
{
    if (_blinkDraw)
        draw_sprite_ext(sprite_index, image_index, x, y, face, 1, 0, c_white, 1);
}

if (dad == o31_eSniper)
{
    var yy = round(t / 5);
    var img;
    
    if ((t % 5) < 2)
        img = 3;
    else
        img = 2;
    
    draw_sprite_part(sprite_index, img, 0, 0, 32, 32 - yy, x + scrChoose(-1, 0, 0, 1), y + yy);
    exit;
}

if (dad == o31_eWarg || dad == o31_eWargB)
{
    if ((t % 6) < 3)
        draw_sprite_ext(sprite_index, image_index, round(x), round(y), face, 1, 0, c_white, 1);
    
    exit;
}

if (dad == o31_eGnome || dad == o31_eGnomeH || dad == o31_eGnomeG)
{
    draw_sprite_ext(sprite_index, image_index, round(x), round(y), face, 1, 0, c_white, 1);
    exit;
}

if (dad == o31_eDashi)
{
    if (_blinkDraw)
        draw_self();
    
    exit;
}

if (dad == o31_eCrabber)
{
    if (_blinkDraw)
        draw_sprite_ext(sprite_index, image_index, round(x), round(y + yOff), face, 1, 0, c_white, 1);
    
    exit;
}

if (dad == o31_eSeeker)
{
    if (_blinkDraw)
        draw_self();
    
    exit;
}

if (dad == o31_eWorm)
{
    draw_self();
    exit;
}

if (dad == o31_eSlimer)
{
    draw_sprite_ext(sprite_index, image_index, x, y, 1, 1, dir, c_white, 1);
    exit;
}
