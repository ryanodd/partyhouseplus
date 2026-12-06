if (specialMelee && meleeTime > 2)
{
    gpu_set_fog(true, c_white, 0, 0);
    draw_sprite_ext(sprite_index, oldFrame[2], x - (2 * deltaX), y - (2 * deltaY), faceDirection, yFlip, oldAngle[2], c_white, 1);
    gpu_set_fog(false, c_white, 0, 0);
}

event_inherited();

if (!verify(o42_Game))
    exit;

if (aiming)
    draw_sprite(s42_Aimer, o42_Game.alt[fightID], x + (AIM_RADIUS * dcos(aimerAngle)), y - (AIM_RADIUS * dsin(aimerAngle)));
