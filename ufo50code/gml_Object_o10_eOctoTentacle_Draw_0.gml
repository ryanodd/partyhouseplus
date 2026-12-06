if (appearTime > 0)
{
    var _d = 64 - min((appearTime div 8) * 8, 64);
    var _lx = (((x - lengthdir_x(((appearTime - 64) div 8) * 8, image_angle)) div 16) * 16) - (lengthdir_x(16, image_angle + 90) * (image_yscale == -1));
    var _ly = (((y - lengthdir_y(((appearTime - 64) div 8) * 8, image_angle)) div 16) * 16) - (lengthdir_y(16, image_angle + 90) * (image_yscale == -1));
    
    if (image_angle == 180)
        _ly += 16;
    
    if (image_angle == 270)
        _lx += 16;
    
    draw_sprite_general(s10_OctoTentacle, 0, _d, 0, max(56 - _d, 0), 16, _lx, _ly, 1, image_yscale, image_angle, c_white, c_white, c_white, c_white, 1);
}
