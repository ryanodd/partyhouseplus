o05_Cursor.visible = false;
explodeTimer++;

with (o05_Rocket)
{
    var targetPadExists = false;
    
    with (o05_Piece)
    {
        if (type == PIECE_ROCKET_PAD || type == PIECE_ROCKET_PAD_ALT)
        {
            if (id == other.target)
                targetPadExists = true;
        }
    }
    
    if (y < (camera_get_view_y(view_get_camera(0)) - 48))
    {
        if (targetPadExists)
        {
            sprite_index = s05_RocketFlightD;
            direction = 270;
            x = target.x;
        }
        else
        {
            instance_destroy();
        }
    }
    
    if (direction == 270)
    {
        if (targetPadExists)
        {
            var hitPad = instance_place(x, y, target);
            
            if (hitPad != -4)
            {
                if (y >= hitPad.y)
                {
                    hitPad.hp--;
                    instance_destroy();
                }
            }
        }
        else if (y > (camera_get_view_y(view_get_camera(0)) + 216 + 24))
        {
            instance_destroy();
        }
    }
}

if (explodeTimer >= EXPLODE_PACE && !instance_exists(o05_Rocket))
{
    explodeTimer = 0;
    
    with (o05_Piece)
    {
        if (hp <= 0)
        {
            gridX = scr05_GetGridX(id);
            gridY = scr05_GetGridY(id);
            
            if (type == PIECE_BOMB)
            {
                scr05_MakeExplosion(gridX - 1, gridY - 1, 1);
                scr05_MakeExplosion(gridX, gridY - 1, 1);
                scr05_MakeExplosion(gridX + 1, gridY - 1, 1);
                scr05_MakeExplosion(gridX - 1, gridY, 1);
                scr05_MakeExplosion(gridX, gridY, 0);
                scr05_MakeExplosion(gridX + 1, gridY, 1);
                scr05_MakeExplosion(gridX - 1, gridY + 1, 1);
                scr05_MakeExplosion(gridX, gridY + 1, 1);
                scr05_MakeExplosion(gridX + 1, gridY + 1, 1);
            }
            
            if (type == PIECE_PLUS)
            {
                scr05_MakeExplosion(gridX, gridY, 0);
                scr05_MakeExplosion(gridX, gridY - 1, 1);
                scr05_MakeExplosion(gridX - 1, gridY, 1);
                scr05_MakeExplosion(gridX + 1, gridY, 1);
                scr05_MakeExplosion(gridX, gridY + 1, 1);
            }
            
            if (type == PIECE_CROSS)
            {
                scr05_MakeExplosion(gridX, gridY, 0);
                scr05_MakeExplosion(gridX - 1, gridY - 1, 1);
                scr05_MakeExplosion(gridX + 1, gridY - 1, 1);
                scr05_MakeExplosion(gridX - 1, gridY + 1, 1);
                scr05_MakeExplosion(gridX + 1, gridY + 1, 1);
            }
            
            if (type == PIECE_TOAD)
            {
                scr05_MakeExplosion(gridX, gridY, 0);
                scr05_MakeExplosion(gridX, gridY - 2, 1);
                scr05_MakeExplosion(gridX - 2, gridY, 1);
                scr05_MakeExplosion(gridX + 2, gridY, 1);
                scr05_MakeExplosion(gridX, gridY + 2, 1);
            }
            
            if (type == PIECE_STRAWMAN_D)
            {
                scr05_MakeExplosion(gridX, gridY, 0);
                scr05_MakeExplosion(gridX, gridY + 1, 1);
                scr05_MakeExplosion(gridX - 1, gridY + 1, 1);
                scr05_MakeExplosion(gridX + 1, gridY + 1, 1);
            }
            
            if (type == PIECE_STRAWMAN_L)
            {
                scr05_MakeExplosion(gridX, gridY, 0);
                scr05_MakeExplosion(gridX - 1, gridY, 1);
                scr05_MakeExplosion(gridX - 1, gridY - 1, 1);
                scr05_MakeExplosion(gridX - 1, gridY + 1, 1);
            }
            
            if (type == PIECE_STRAWMAN_U)
            {
                scr05_MakeExplosion(gridX, gridY, 0);
                scr05_MakeExplosion(gridX, gridY - 1, 1);
                scr05_MakeExplosion(gridX - 1, gridY - 1, 1);
                scr05_MakeExplosion(gridX + 1, gridY - 1, 1);
            }
            
            if (type == PIECE_STRAWMAN_R)
            {
                scr05_MakeExplosion(gridX, gridY, 0);
                scr05_MakeExplosion(gridX + 1, gridY, 1);
                scr05_MakeExplosion(gridX + 1, gridY - 1, 1);
                scr05_MakeExplosion(gridX + 1, gridY + 1, 1);
            }
            
            if (type == PIECE_SNAKE_H)
            {
                scr05_MakeExplosion(gridX, gridY, 0);
                scr05_MakeExplosion(gridX + 1, gridY, 1);
                scr05_MakeExplosion(gridX - 1, gridY, 1);
            }
            
            if (type == PIECE_SNAKE_V)
            {
                scr05_MakeExplosion(gridX, gridY, 0);
                scr05_MakeExplosion(gridX, gridY + 1, 1);
                scr05_MakeExplosion(gridX, gridY - 1, 1);
            }
            
            if (type == PIECE_CANNON_D)
            {
                scr05_MakeExplosion(gridX, gridY, 0);
                
                for (var i = 1; i < BOARD_HEIGHT; i++)
                    scr05_MakeExplosion(gridX, gridY + i, 1);
            }
            
            if (type == PIECE_CANNON_L)
            {
                scr05_MakeExplosion(gridX, gridY, 0);
                
                for (var i = 1; i < BOARD_WIDTH; i++)
                    scr05_MakeExplosion(gridX - i, gridY, 1);
            }
            
            if (type == PIECE_CANNON_U)
            {
                scr05_MakeExplosion(gridX, gridY, 0);
                
                for (var i = 1; i < BOARD_HEIGHT; i++)
                    scr05_MakeExplosion(gridX, gridY - i, 1);
            }
            
            if (type == PIECE_CANNON_R)
            {
                scr05_MakeExplosion(gridX, gridY, 0);
                
                for (var i = 1; i < BOARD_WIDTH; i++)
                    scr05_MakeExplosion(gridX + i, gridY, 1);
            }
            
            if (type == PIECE_ROCKET || type == PIECE_ROCKET_ALT)
            {
                scrSfx(o05_Game.soundRocketLaunch, 65);
                obj = instance_create(x, y, o05_Rocket);
                obj.target = target;
                
                if (type == PIECE_ROCKET_ALT)
                    obj.image_index = 1;
                else
                    obj.image_index = 0;
                
                scr05_MakeExplosion(gridX, gridY, 0);
            }
            
            if (type == PIECE_ROCKET_PAD || type == PIECE_ROCKET_PAD_ALT)
            {
                scr05_MakeExplosion(gridX - 1, gridY - 1, 1);
                scr05_MakeExplosion(gridX, gridY - 1, 1);
                scr05_MakeExplosion(gridX + 1, gridY - 1, 1);
                scr05_MakeExplosion(gridX - 1, gridY, 1);
                scr05_MakeExplosion(gridX, gridY, 0);
                scr05_MakeExplosion(gridX + 1, gridY, 1);
                scr05_MakeExplosion(gridX - 1, gridY + 1, 1);
                scr05_MakeExplosion(gridX, gridY + 1, 1);
                scr05_MakeExplosion(gridX + 1, gridY + 1, 1);
            }
            
            if (type == PIECE_CULTIST)
            {
                scr05_MakeExplosion(gridX, gridY, 0);
                scr05_MakeExplosion(gridX, gridY - 1, 1);
                scr05_MakeExplosion(gridX - 1, gridY, 1);
                scr05_MakeExplosion(gridX + 1, gridY, 1);
                scr05_MakeExplosion(gridX, gridY + 1, 1);
                o05_Game.cultistsTriggered = true;
            }
            
            instance_destroy();
        }
    }
    
    if (cultistsTriggered)
    {
        with (o05_Piece)
        {
            if (type == PIECE_CULTIST && hp > 0)
            {
                gridX = scr05_GetGridX(id);
                gridY = scr05_GetGridY(id);
                scr05_MakeExplosion(gridX, gridY, 0);
                scr05_MakeExplosion(gridX, gridY - 1, 1);
                scr05_MakeExplosion(gridX - 1, gridY, 1);
                scr05_MakeExplosion(gridX + 1, gridY, 1);
                scr05_MakeExplosion(gridX, gridY + 1, 1);
                instance_destroy();
            }
        }
    }
    
    if (instance_exists(o05_Explosion) || instance_exists(o05_Rocket))
    {
        scrSfx(o05_Game.soundExplosion[scrIRandomRange(0, 5)], 60);
        
        with (o05_Explosion)
        {
            gridX = scr05_GetGridX(id);
            gridY = scr05_GetGridY(id);
            var hitPiece = scr05_GetPiece(gridX, gridY);
            
            if (verify(hitPiece))
            {
                hitPiece.hp--;
                hitPiece.damageTimer = 24;
                
                if (hitPiece.hp <= 0)
                {
                    if (hitPiece.type == PIECE_BOSS)
                    {
                        o05_Game.state = STATE_VICTORY;
                        o05_Game.subState = 0;
                        o05_Game.stateTimer = 0;
                    }
                    else if (hitPiece.type == PIECE_DEMON_MINOR || hitPiece.type == PIECE_DEMON_MAJOR || hitPiece.type == PIECE_DEMON_ELDER || hitPiece.type == PIECE_TOWNIE)
                    {
                        with (hitPiece)
                        {
                            o05_Game.totalKills++;
                            
                            if (!o05_Game.DEATH_ANIMATIONS)
                            {
                                var fx = instance_create(x, y, o05_DyingCharacter);
                                fx.depth = (room_height - y) + 9;
                                fx.sprite_index = sprite_index;
                            }
                            else
                            {
                                var deathSprite = -1;
                                
                                if (type == PIECE_DEMON_MINOR)
                                    deathSprite = s05_DemonMinorDie;
                                
                                if (type == PIECE_DEMON_MAJOR)
                                    deathSprite = s05_DemonMajorDie;
                                
                                if (type == PIECE_DEMON_ELDER)
                                    deathSprite = s05_DemonElderDie;
                                
                                if (sprite_index == s05_TownieMan || sprite_index == s05_TownieManAlt)
                                    deathSprite = s05_TownieManDie;
                                
                                if (sprite_index == s05_TownieWoman || sprite_index == s05_TownieWomanAlt)
                                    deathSprite = s05_TownieWomanDie;
                                
                                var fx = scrFX(deathSprite, 0.1, x, y);
                                fx.depth = (room_height - y) + 9;
                            }
                            
                            instance_destroy();
                        }
                    }
                }
            }
        }
    }
    else
    {
        muteBGM();
        scrSfx(soundDisplayStat, 80);
        state = STATE_ROUND_OVER;
        subState = 0;
        stateTimer = 0;
        demonCounter = 0;
        townieCounter = 0;
        exit;
    }
}
