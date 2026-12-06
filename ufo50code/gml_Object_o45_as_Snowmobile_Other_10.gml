if (!place_meeting(x + hspd, y - 16, obj_floor))
{
    y -= 16;
}
else
{
    hspd = -sign(hspd) * S_RUN_ACCEL;
    faceLeft = !faceLeft;
}
