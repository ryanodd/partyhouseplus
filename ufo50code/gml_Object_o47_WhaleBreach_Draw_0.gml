if (preset)
{
    var _img = (elpsize / 10) * 3;
    _img = min(floor(_img), 2);
    draw_sprite(s47_WhaleShadow, _img, x, 137);
}

if (active)
    draw_self();
