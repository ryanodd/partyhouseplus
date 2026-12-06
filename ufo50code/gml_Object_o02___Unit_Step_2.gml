if (hurt)
    hurt--;

if (promoted > 0 && promoted < 80)
{
    promoted++;
    
    if (promoted == 30)
    {
        with (o02_Game)
        {
            if (other.team <= players && state == STATE_PLAY)
                scrSfx(soundUnitPromotion, 60);
        }
    }
}

if (swapping)
{
    swapFromX = approach(swapFromX, x, SWAP_SPEED);
    swapFromY = approach(swapFromY, y, SWAP_SPEED);
    
    if (swapFromX == x && swapFromY == y)
        swapping = false;
    
    drawX = true_round(swapFromX);
    drawY = true_round(swapFromY);
}
else
{
    drawX = true_round(x);
    drawY = true_round(y);
}

if (sprite_index == s02_Appearing)
{
    image_speed = 0.3;
    
    if (scrAnimationOver())
        sprite_index = scr02_GetSprite(type, 0);
}

if (type == RED_GRUNTS || type == BLUE_GRUNTS)
{
    if (sprite_index != s02_Appearing && wingmen >= 3)
    {
        var _setSprite = scr02_GetSprite(type, 1);
        
        if (sprite_index != _setSprite && !suppressFormationSound)
        {
            with (o02_Game)
                scrSfx(soundUnitFormation, 50);
        }
        
        sprite_index = _setSprite;
    }
    
    if (sprite_index == scr02_GetSprite(type, 1) && wingmen < 3)
        sprite_index = scr02_GetSprite(type, 0);
    
    suppressFormationSound = false;
}

if (hasSpear && stabbing)
{
    if (sprite_index != scr02_GetSprite(type, 1))
    {
        sprite_index = scr02_GetSprite(type, 1);
        image_speed = 0.2;
        image_index = 0;
    }
    
    if ((image_index + image_speed) >= image_number)
    {
        sprite_index = scr02_GetSprite(type, 0);
        stabbing = false;
    }
}

if (type == RED_SHIELDMEN || type == BLUE_SHIELDMEN)
{
    if (damage > 0 && !hurt && sprite_index == scr02_GetSprite(type, 0))
    {
        sprite_index = scr02_GetSprite(type, 1);
        
        if (team == RED)
            shieldFX = scrFX(s02_ShieldDestroy, 0.2, x, y);
        else if (team == BLUE)
            shieldFX = scrFX(s02_ShieldDestroyB, 0.2, x, y);
    }
    
    with (shieldFX)
    {
        x = other.x;
        y = other.y;
        depth = 65;
    }
    
    if (!verify(shieldFX))
        shieldFX = -4;
}

with (stabbedAboveFX)
    x = other.x + 16;

if (!verify(stabbedAboveFX))
    stabbedAboveFX = -4;

with (stabbedBelowFX)
    x = other.x + 16;

if (!verify(stabbedBelowFX))
    stabbedBelowFX = -4;

depth = 100;

if (type == RED_GRUNTS || type == BLUE_GRUNTS)
{
    if (sprite_index == scr02_GetSprite(type, 1))
        depth = 80;
}
else if (hasSpear)
{
    if (!stabbing)
        depth = 90;
    else
        depth = 70;
    
    if (team == RED)
        depth += round((x - LEFT_EDGE) / 32);
    else
        depth += (8 - round((x - LEFT_EDGE) / 32));
}
