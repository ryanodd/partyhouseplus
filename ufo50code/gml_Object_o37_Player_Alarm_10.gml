if (sprite_index == s37_PlayerR && !faceLeft)
{
    sprite_index = s37_PlayerU;
    faceLeft = false;
}
else if (sprite_index == s37_PlayerU)
{
    sprite_index = s37_PlayerR;
    faceLeft = true;
}
else if (sprite_index == s37_PlayerR && faceLeft)
{
    sprite_index = s37_PlayerD;
    faceLeft = false;
}
else if (sprite_index == s37_PlayerD)
{
    sprite_index = s37_PlayerR;
    faceLeft = false;
}
else
{
    sprite_index = s37_PlayerR;
    faceLeft = false;
}

alarm[10] = 10;
