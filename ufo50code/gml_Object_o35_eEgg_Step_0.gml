if (o35_Game.gameState != 1 || instance_exists(oTextBox))
{
    image_index -= image_speed;
    exit;
}

event_inherited();

if (hp > 0)
{
    if (hatchTime > 0)
    {
        hatchTime--;
    }
    else
    {
        if (sprite_index != s35_eEggHatch)
        {
            sprite_index = s35_eEggHatch;
            image_index = 0;
            image_speed = 0.2;
            state = 1;
        }
        else if (image_index > (image_number - 1))
        {
            with (o35_Game)
                scrSfx(soundEnemyEggHatch, 60);
            
            with (instance_create(x, y, oFX_TimedSprite))
            {
                depth = other.depth + 1;
                sprite_index = s35_eEggHatch;
                image_index = 3;
                
                if (!other.inForeground)
                    image_blend = c_black;
            }
            
            with (instance_create(x, y, o35_eLarva))
                inForeground = other.inForeground;
            
            instance_destroy();
        }
        
        exit;
    }
}

scr35_EnemyStep(false, false, false, false, false, false, false, false);
