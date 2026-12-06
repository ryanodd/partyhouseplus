if (scrOnScreenEx(0))
{
    var rubble = instance_create(x + 8 + lengthdir_x(14, dir), y + 8 + lengthdir_y(14, dir), o16_Rubble);
    rubble.sprite_index = s16_eChopperEye;
    rubble.image_index = 0;
    rubble.direction = 90 + scrIRandomRange(-45, 45);
    rubble.speed = scrChoose(1, 1.5, 2);
    rubble = instance_create(x + 8 + lengthdir_x(14, dir + 180), y + 8 + lengthdir_y(14, dir + 180), o16_Rubble);
    rubble.sprite_index = s16_eChopperEye;
    rubble.image_index = 0;
    rubble.direction = 90 + scrIRandomRange(-45, 45);
    rubble.speed = scrChoose(1, 1.5, 2);
}
