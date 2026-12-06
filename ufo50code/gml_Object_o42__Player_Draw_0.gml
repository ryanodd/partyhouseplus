if (inMelee && meleeTime > 2)
{
    gpu_set_fog(true, c_white, 0, 0);
    draw_sprite_ext(sprite_index, oldFrame[2], x - (2 * deltaX), y - (2 * deltaY), faceDirection, yFlip, oldAngle[2], c_white, 1);
    gpu_set_fog(false, c_white, 0, 0);
}

if ((invincible % 4) < 2 || disableAll)
{
    var yOff = sign(tKnockdownOffset);
    draw_sprite_ext(sprite_index, image_index, x, y + yOff, faceDirection, yFlip, spriteAngle, c_white, 1);
}

if (wasBlocked && !disableAll)
    draw_sprite(s42_DizzyStars, floor(meleeRecovery / 8) % 3, x, y - 8);
