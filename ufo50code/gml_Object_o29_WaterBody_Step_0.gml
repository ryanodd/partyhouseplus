if (!instance_exists(o29_Game))
    exit;

if (o29_Game.state == o29_Game.STATE_LEVEL_GEN)
    exit;

timer++;
timeActive++;

if (instance_exists(drain))
{
    with (drain)
    {
        if (collision_rectangle(x, y, x + 7, y + 15, oJPlat___Wall, 0, 1) && collision_rectangle(x + 8, y, x + 15, y + 15, oJPlat___Wall, 0, 1) && (other.image_yscale % 2) == (other.waterAmount % 2))
        {
            other.state = other.STEADY;
        }
        else if (other.state != other.EMPTY && other.state != other.EMPTY_BEGIN)
        {
            with (o29_Game)
                scrSfx(soundWaterUnblock, 80, false, false);
            
            other.emptyDelay = 64;
            other.state = other.EMPTY_BEGIN;
        }
    }
}
else if (instance_exists(faucet))
{
    with (faucet)
    {
        if (instance_place(x, y, oJPlat___Wall))
        {
            if (other.state != other.EMPTY && other.state != other.EMPTY_BEGIN)
            {
                if (scrOnScreenEx(96))
                {
                    with (o29_Game)
                        scrSfx(soundWaterUnblock, 80, false, false);
                }
                
                other.emptyDelay = 64;
                other.state = other.EMPTY_BEGIN;
            }
        }
        else if (other.state != other.FILL && other.state != other.FILL_BEGIN)
        {
            if (scrOnScreenEx(96))
            {
                with (o29_Game)
                    scrSfx(soundWaterUnblock, 80, false, false);
            }
            
            other.state = other.FILL_BEGIN;
        }
    }
}

if (state == FILL_BEGIN)
{
    visible = true;
    
    if ((timer % 8) == 0)
        flowStep++;
    
    if (flowStep == numFlowSteps)
        state = FILL;
}
else if (state == FILL && o29_Game.state != o29_Game.STATE_RESPAWN)
{
    if (image_yscale < waterAmount)
    {
        if ((timer % 16) == 0)
        {
            with (o29_Game)
                scrSfx(soundWaterLevelChange, 50, false, false);
            
            image_yscale += 0.5;
            y -= 8;
            
            for (var i = 0; i < numTops; i++)
            {
                with (top[i])
                    y -= 8;
            }
        }
    }
}
else if (state == EMPTY_BEGIN)
{
    emptyDelay--;
    
    if (emptyDelay <= 0 && o29_Game.state != o29_Game.STATE_RESPAWN)
        state = EMPTY;
}
else if (state == EMPTY)
{
    flowStep = 0;
    
    if (image_yscale > 0)
    {
        if ((timer % 24) == 0)
        {
            with (o29_Game)
                scrSfx(soundWaterLevelChange, 50, false, false);
            
            with (o29_PlayerDead)
            {
                if (onWater && instance_place(x, y, other))
                    y += 8;
                
                if (instance_place(x, y, oJPlat___Wall) || instance_place(x, y, o29_Spikes))
                {
                    if (sprite_index == s29_PlayerDie)
                        scr29_Explode(s29_BodyPart);
                    else
                        scr29_Explode(s29_BodyPart2);
                    
                    instance_destroy();
                }
            }
            
            image_yscale -= 0.5;
            y += 8;
            
            for (var i = 0; i < numTops; i++)
            {
                with (top[i])
                    y += 8;
            }
            
            if (image_yscale == 0)
                visible = false;
        }
    }
}
