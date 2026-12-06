event_inherited();

if (alerted)
    ADDITIONAL_HEIGHT = 9;
else
    ADDITIONAL_HEIGHT = 17;

if (shrinking)
{
    sprite_index = s41_MaxShrinking;
    image_speed = 0.1;
}
else if (crouching)
{
    sprite_index = s41_MaxShrinking;
    image_index = 0;
    image_speed = 0;
}
else if (talking)
{
    sprite_index = s41_MaxTalking;
    image_speed = 0.1;
}
else if (alerted)
{
    sprite_index = s41_MaxSmelling;
    image_speed = 0.1;
}
else if (deltaX != 0 || deltaY != 0)
{
    sprite_index = s41_Max;
    image_speed = 0.2;
    
    if (global.mmUpgrades[UP_WINGS] && !onGround)
    {
        image_speed = 0;
        image_index = 1;
    }
}
else if (itchy && vulnerable)
{
    sprite_index = s41_MaxItchy;
    image_speed = 0.15;
}
else
{
    sprite_index = s41_Max;
    image_speed = 0;
    image_index = 0;
    
    if (global.mmUpgrades[UP_WINGS] && !onGround)
    {
        image_speed = 0;
        image_index = 1;
    }
}

if (!vulnerable)
{
    if (sprite_index == s41_Max)
        sprite_index = s41_MaxArmored;
    
    if (sprite_index == s41_MaxTalking)
        sprite_index = s41_MaxTalkingArmored;
    
    if (sprite_index == s41_MaxSmelling)
        sprite_index = s41_MaxSmellingArmored;
}
