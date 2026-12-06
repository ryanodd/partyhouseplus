if (instance_exists(oTextBox) || hux_intro < 150)
    exit;

if (!invincible && z <= 8 && (abs(other.y - y) <= 4 || other.object_index == o45_eCarBrown || other.object_index == o45_eCarWhite || other.object_index == o45_hux_eSemi || flying))
{
    event_user(0);
    alarm[2] = 120;
    alarm[3] = 20;
    var _dir = point_direction((other.x - sprite_get_xoffset(other.sprite_index)) + (sprite_width * 0.5), other.y, x, y);
    xVel = sign(lengthdir_x(2, _dir)) * 2;
    yVel = sign(lengthdir_y(2, _dir)) * 2;
    
    if (z == 0 && !flying)
        zVel = 5;
}
