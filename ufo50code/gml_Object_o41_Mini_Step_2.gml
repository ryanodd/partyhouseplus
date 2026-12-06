event_inherited();
x++;
x--;

if (sprite_index == s41_Mini || sprite_index == s41_MiniChitin)
{
    if (image_index == FRAME_STAND_OBJ)
        image_index = FRAME_STAND;
    
    if (image_index == FRAME_RUN1_OBJ)
        image_index = FRAME_RUN1;
    
    if (image_index == FRAME_RUN2_OBJ)
        image_index = FRAME_RUN2;
    
    if (image_index == FRAME_CROUCH_OBJ)
        image_index = FRAME_CROUCH;
    
    if (image_index == FRAME_TALK_OBJ)
        image_index = FRAME_TALK;
    
    if (image_index == FRAME_DIE_OBJ)
        image_index = FRAME_DIE;
    
    if (image_index == FRAME_WHISTLE_OBJ)
        image_index = FRAME_WHISTLE;
}

if (itemGainedSprite != -1)
{
    sprite_index = s41_Mini;
    image_speed = 0;
    image_index = FRAME_STAND_OBJ;
}
else if (talking)
{
    sprite_index = s41_Mini;
    image_speed = 0;
    animationTimer++;
    
    if (animationTimer > 9)
    {
        animationTimer = 0;
        
        if (image_index == FRAME_STAND)
            image_index = FRAME_TALK;
        else
            image_index = FRAME_STAND;
    }
}
else if (angry)
{
    sprite_index = s41_Mini;
    image_speed = 0;
    animationTimer++;
    
    if (animationTimer > 9)
    {
        animationTimer = 0;
        
        if (image_index == FRAME_ANGRY1)
            image_index = FRAME_ANGRY2;
        else
            image_index = FRAME_ANGRY1;
    }
}
else if (jumpDownTimer)
{
    sprite_index = s41_Mini;
    image_speed = 0;
    
    if (!superSmall)
    {
        if (deltaY <= 0)
            image_index = FRAME_JUMP_RISE;
        else
            image_index = FRAME_JUMP_FALL;
    }
    else
    {
        image_index = FRAME_RUN1_TINY;
    }
}
else if (kickTimer)
{
    sprite_index = s41_Mini;
    image_speed = 0;
    animationTimer = 0;
    
    if (kickTimer > 6)
        image_index = FRAME_RUN2;
    else
        image_index = FRAME_KICK;
}
else if (commandTimer)
{
    sprite_index = s41_Mini;
    image_speed = 0;
    animationTimer = 0;
    image_index = FRAME_TALK;
}
else if (whistling)
{
    sprite_index = s41_Mini;
    image_speed = 0;
    animationTimer = 0;
    image_index = FRAME_WHISTLE;
}
else if (pickupTimer)
{
    sprite_index = s41_Mini;
    image_speed = 0;
    animationTimer = 0;
    image_index = FRAME_PULL;
}
else if (handsupTimer)
{
    sprite_index = s41_Mini;
    image_speed = 0;
    animationTimer = 0;
    image_index = FRAME_STAND_OBJ;
}
else if (restoreTimer)
{
    sprite_index = s41_Mini;
    image_speed = 0;
    animationTimer = 0;
    
    if (restoreTimer >= 32)
    {
        if ((restoreTimer % 10) == 0)
        {
            if (image_index == FRAME_STAND || image_index == FRAME_STAND_OBJ)
                image_index = FRAME_STAND_TINY;
            else
                image_index = FRAME_STAND;
        }
    }
    else
    {
        image_index = FRAME_STAND_TINY;
    }
}
else if (growTimer)
{
    if (growTimer >= 100)
    {
        if (!global.mmObj.on)
            sprite_index = s41_MiniGrowing;
        else
            sprite_index = s41_MiniGrowingWithObj;
        
        image_index = 1;
        image_speed = 0;
    }
    else if (growTimer >= 30)
    {
        if (!global.mmObj.on)
        {
            if (!global.mmUpgrades[UP_CHITIN])
                sprite_index = s41_MiniGrowing;
            else
                sprite_index = s41_MiniGrowingChitin;
        }
        else if (!global.mmUpgrades[UP_CHITIN])
        {
            sprite_index = s41_MiniGrowingWithObj;
        }
        else
        {
            sprite_index = s41_MiniGrowingWithObjChitin;
        }
        
        image_speed = 0.1;
    }
    else
    {
        sprite_index = s41_Mini;
        image_index = FRAME_STAND;
        image_speed = 0;
    }
}
else if (superShrinkTimer)
{
    sprite_index = s41_Mini;
    image_speed = 0;
    animationTimer = 0;
    
    if (superShrinkTimer >= 32)
    {
        if ((superShrinkTimer % 10) == 0)
        {
            if (image_index == FRAME_STAND_TINY)
                image_index = FRAME_CROUCH;
            else
                image_index = FRAME_STAND_TINY;
        }
    }
    else
    {
        image_index = FRAME_CROUCH;
    }
}
else if (shrinkTimer)
{
    sprite_index = s41_Mini;
    image_speed = 0;
    animationTimer = 0;
    
    if (shrinkTimer >= 100)
    {
        image_index = FRAME_STAND_TINY;
    }
    else if (shrinkTimer >= 30)
    {
        if ((shrinkTimer % 10) == 0)
        {
            if (image_index == FRAME_STAND_TINY)
                image_index = FRAME_CROUCH;
            else
                image_index = FRAME_STAND_TINY;
        }
    }
    else
    {
        image_index = FRAME_CROUCH;
    }
}
else if (onGround)
{
    sprite_index = s41_Mini;
    image_speed = 0;
    
    if (inCrouch)
    {
        animationTimer = 0;
        image_index = FRAME_CROUCH;
    }
    else if (deltaX == 0)
    {
        animationTimer = 0;
        
        if (!superSmall)
            image_index = FRAME_STAND;
        else
            image_index = FRAME_STAND_TINY;
    }
    else
    {
        if (!superSmall)
        {
            if (image_index != FRAME_RUN1 && image_index != FRAME_RUN2)
                image_index = FRAME_RUN1;
        }
        else if (image_index != FRAME_RUN1_TINY && image_index != FRAME_RUN2_TINY)
        {
            image_index = FRAME_RUN1_TINY;
        }
        
        animationTimer++;
        var runningChangeFrame = 6;
        
        if (abs(deltaX) >= 0.8)
            runningChangeFrame = 6;
        
        if (abs(deltaX) >= 1.6)
            runningChangeFrame = 5;
        
        if (abs(deltaX) >= 2.2)
            runningChangeFrame = 4;
        
        if (abs(deltaX) >= 3)
            runningChangeFrame = 3;
        
        if (animationTimer > runningChangeFrame)
        {
            animationTimer = 0;
            
            if (!superSmall)
            {
                if (image_index == FRAME_RUN1)
                    image_index = FRAME_RUN2;
                else if (image_index == FRAME_RUN2)
                    image_index = FRAME_RUN1;
            }
            else if (image_index == FRAME_RUN1_TINY)
            {
                image_index = FRAME_RUN2_TINY;
            }
            else if (image_index == FRAME_RUN2_TINY)
            {
                image_index = FRAME_RUN1_TINY;
            }
        }
    }
}
else
{
    sprite_index = s41_Mini;
    image_speed = 0;
    
    if (!superSmall)
    {
        if (fallTimer >= 100 && !global.mmUpgrades[UP_SURVIVEFALL])
        {
            if (!lethalFallSoundPlayed)
            {
                with (o41_Game)
                    scrSfx(soundLethalFall, 50);
                
                lethalFallSoundPlayed = true;
            }
            
            image_index = FRAME_DIE;
        }
        else if (deltaY <= 0)
        {
            image_index = FRAME_JUMP_RISE;
        }
        else
        {
            image_index = FRAME_JUMP_FALL;
        }
    }
    else
    {
        image_index = FRAME_RUN1_TINY;
    }
}

if (global.mmObj.on && (sprite_index == s41_Mini || sprite_index == s41_MiniChitin))
{
    if (image_index == FRAME_STAND)
        image_index = FRAME_STAND_OBJ;
    
    if (image_index == FRAME_RUN1)
        image_index = FRAME_RUN1_OBJ;
    
    if (image_index == FRAME_RUN2)
        image_index = FRAME_RUN2_OBJ;
    
    if (image_index == FRAME_CROUCH)
        image_index = FRAME_CROUCH_OBJ;
    
    if (image_index == FRAME_TALK)
        image_index = FRAME_TALK_OBJ;
    
    if (image_index == FRAME_DIE)
        image_index = FRAME_DIE_OBJ;
    
    if (image_index == FRAME_WHISTLE)
        image_index = FRAME_WHISTLE_OBJ;
    
    if (image_index == FRAME_JUMP_RISE)
        image_index = FRAME_JUMP_RISE_OBJ;
    
    if (image_index == FRAME_JUMP_FALL)
        image_index = FRAME_JUMP_FALL_OBJ;
}

if (global.mmUpgrades[UP_CHITIN] && sprite_index == s41_Mini)
    sprite_index = s41_MiniChitin;

with (o41_MiniPlatform)
{
    if (global.mmObj.on && !other.superSmall)
    {
        aX = other.aX - 8;
        aY = other.bbox_top;
        x = round(x);
        y = round(y);
    }
    else
    {
        x = -32;
        y = -32;
        aX = -32;
        aY = -32;
    }
}
