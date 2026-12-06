if (worth > 0)
{
    hp = 0;
    image_index = 0;
    stunned = true;
    vspd = -3;
    hspd = sign(x - other.x) * 4;
    worth = 0;
}
