draw_clear_alpha(c_black, 1);

for (var i = 0; i < ORB_DENSITY; i++)
{
    var _scale = i / ORB_DENSITY;
    var _position_h = lerp(-360, 360, _scale);
    _position_h = scrWrapRange(_position_h + rotation, -360, 360);
    var _x = floor(dsin(_position_h) * RADIUS);
    var _y = floor(_position_h * dcos(stretch));
    var _img = lerp(0, 7, 1 - min(abs(_position_h) / 180, 1));
    _img = round(_img);
    draw_sprite(sCrackOrbA, _img, CENTER_X + _x, CENTER_Y + _y);
}
