if (state != UnknownEnum.Value_m99 && hp <= 0)
{
    state = UnknownEnum.Value_m99;
    visible = true;
    sprite_index = spriteDie;
    image_index = 0;
    image_speed = 0;
    img = 0;
    deathSoundBuffered = true;
}
else if (state == UnknownEnum.Value_m99)
{
    sprite_index = spriteDie;
    image_index = 0;
    image_speed = 0;
    img = min(img + 0.1, image_number - 1);
    
    if (img == (image_number - 1))
    {
        isVanishing++;
        
        if (isVanishing > deathTime)
            instance_destroy();
        else if ((isVanishing % 8) < 4)
            visible = false;
        else
            visible = true;
    }
}

enum UnknownEnum
{
    Value_m99 = -99
}
