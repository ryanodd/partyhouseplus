event_inherited();

if (onLadder)
{
    sprite_index = s29_PlayerClimbing;
    
    if (deltaY != 0)
        image_speed = 0.2;
    else
        image_speed = 0;
}
else if (onGround)
{
    if (deltaX == 0)
    {
        image_speed = 0;
        image_index = 0;
        sprite_index = s29_Player;
    }
    else
    {
        if (pressRight || pressLeft)
            image_index = 1;
        
        image_speed = (abs(deltaX) / MOVE_SPEED) * 0.26;
        sprite_index = s29_Player;
    }
}
else if (!inWater)
{
    sprite_index = s29_PlayerJumping;
}
else
{
    if (deltaX != 0 || deltaY < 0)
        image_speed = 0.1;
    else
        image_speed = 0;
    
    sprite_index = s29_PlayerSwimming;
}

if (controller == 2)
{
    if (sprite_index == s29_Player)
        sprite_index = s29_Player2;
    
    if (sprite_index == s29_PlayerJumping)
        sprite_index = s29_PlayerJumping2;
    
    if (sprite_index == s29_PlayerSwimming)
        sprite_index = s29_PlayerSwimming2;
    
    if (sprite_index == s29_PlayerClimbing)
        sprite_index = s29_PlayerClimbing2;
}
