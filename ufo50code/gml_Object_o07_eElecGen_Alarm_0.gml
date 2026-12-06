for (var i = 0; i < (image_xscale * 32); i += 32)
{
    var obj = instance_create(x + i, y, o07_eElec);
    obj.sprite_index = s07_eElecWeak;
    obj.image_angle = other.image_angle;
    obj.alarm[1] = 120;
    obj.damage = 0;
}

alarm[0] = createTimer + 360;
