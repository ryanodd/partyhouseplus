var ty = y + (walkToggle * 4);
var tx = (x + ((rightCount > 0) * 2)) - ((leftCount > 0) * 2);

if (state == UnknownEnum.Value_3)
    ty += 8;

var _outline = false;
var _outlinecol = 16777215;

if (!mainBody)
{
    _outline = true;
    _outlinecol = global.palette[4];
    
    if (alarm[1] < scrIRandom(100))
        exit;
}

if (state == UnknownEnum.Value_1 && animCount > 20 && (animCount % 2) == 0 && weapon_index != -1)
{
    with (instance_create(tx, ty, oFX_TimedSprite))
    {
        sprite_index = other.weapon_index;
        image_index = other.img;
        image_speed = 0;
        depth = other.depth - 1;
        flicker = true;
        matte = global.palette[3];
        alarm[0] = 4;
    }
}

if (o35_Game.isInvisible > 0 && mainBody)
{
    if ((round(o35_Game.isInvisible * 100) % 5) == 0)
    {
        with (instance_create(tx, ty, oFX_TimedSprite))
        {
            sprite_index = other.sprite_index;
            
            if (other.hopCount != 0)
                image_index = 1 + (other.hopCount > 0);
            else
                image_index = other.img;
            
            image_speed = 0;
            depth = other.depth + 1;
            flicker = true;
            alarm[0] = 9;
        }
    }
    
    if ((round(o35_Game.isInvisible * 100) % 5) == 0 && weapon_index != -1 && hasWeapon)
    {
        with (instance_create(tx, ty, oFX_TimedSprite))
        {
            sprite_index = other.weapon_index;
            
            if (other.hopCount != 0)
                image_index = 1 + (other.hopCount > 0);
            else
                image_index = other.img;
            
            image_speed = 0;
            depth = other.depth + 1;
            flicker = true;
            alarm[0] = 9;
        }
    }
}

if (o35_Game.isPowerful > 0 && mainBody)
{
    _outline = true;
    _outlinecol = global.palette[11];
}

if (o35_Game.isBurning > 0 && mainBody)
{
    _outline = true;
    _outlinecol = global.palette[scrChoose(2, 3, 10, 18)];
}

if (o35_Game.isShielded > 0 && mainBody)
{
    _outline = true;
    _outlinecol = global.palette[lerp(3, 24, (current_time div 3) % 2)];
}

if (o35_Game.isPoisoned > 0 && mainBody)
{
    _outline = true;
    _outlinecol = global.palette[lerp(12, 24, (current_time div 3) % 2)];
}

if (o35_Game.isHasted > 0 && mainBody)
{
    _outline = true;
    _outlinecol = global.palette[5];
    
    with (instance_create(x, y, oFX_TimedSprite))
    {
        sprite_index = other.sprite_index;
        
        if (other.hopCount != 0)
            image_index = 1 + (other.hopCount > 0);
        else
            image_index = other.img;
        
        image_speed = 0;
        depth = other.depth + 1;
        matte = global.palette[5];
        alarm[0] = 5;
    }
}

if (_outline)
{
    for (var _o = 1; _o < 9; _o += 2)
    {
        var _ox = (tx + (_o % 3)) - 1;
        var _oy = (ty + (_o div 3)) - 1;
        
        if (hopCount != 0)
        {
            scrSpriteColored(sprite_index, 1 + (hopCount > 0), _ox, _oy + abs(hopSpeed * 2), image_xscale, image_yscale, _outlinecol);
            
            if (weapon_index != -1 && hasWeapon)
                scrSpriteColored(weapon_index, 1 + (hopCount > 0), _ox, _oy, image_xscale, image_yscale, _outlinecol);
            
            if (shield_index != -1 && hasShield)
                scrSpriteColored(shield_index, shieldimg[1 + (hopCount > 0)], _ox + shieldx[1 + (hopCount > 0)], _oy + abs(hopSpeed * 2) + shieldy[1 + (hopCount > 0)], image_xscale, image_yscale, _outlinecol);
        }
        else
        {
            scrSpriteColored(sprite_index, img, _ox, _oy, image_xscale, image_yscale, _outlinecol);
            
            if (weapon_index != -1 && hasWeapon)
                scrSpriteColored(weapon_index, img, _ox, _oy, image_xscale, image_yscale, _outlinecol);
            
            if (shield_index != -1 && hasShield)
                scrSpriteColored(shield_index, shieldimg[img], _ox + shieldx[img], _oy + shieldy[img], image_xscale, image_yscale, _outlinecol);
        }
    }
}

if (!mainBody && !mainReplacer)
{
    if (hopCount != 0)
    {
        scrSpriteColored(sprite_index, 1 + (hopCount > 0), tx, ty + abs(hopSpeed * 2), image_xscale, image_yscale, 0);
        
        if (weapon_index != -1 && hasWeapon)
            scrSpriteColored(weapon_index, 1 + (hopCount > 0), tx, ty, image_xscale, image_yscale, 0);
        
        if (shield_index != -1 && hasShield)
            scrSpriteColored(shield_index, shieldimg[1 + (hopCount > 0)], tx + shieldx[1 + (hopCount > 0)], ty + abs(hopSpeed * 2) + shieldy[1 + (hopCount > 0)], image_xscale, image_yscale, 0);
    }
    else
    {
        scrSpriteColored(sprite_index, img, tx, ty, image_xscale, image_yscale, 0);
        
        if (weapon_index != -1 && hasWeapon)
            scrSpriteColored(weapon_index, img, tx, ty, image_xscale, image_yscale, 0);
        
        if (shield_index != -1 && hasShield)
            scrSpriteColored(shield_index, shieldimg[img], tx + shieldx[img], ty + shieldy[img], image_xscale, image_yscale, 0);
    }
    
    exit;
}

var _a = 1;

if (!blinkToggle)
{
    if (hopCount != 0)
    {
        scrSpriteColored(sprite_index, 1 + (hopCount > 0), tx, ty + abs(hopSpeed * 2), image_xscale, image_yscale, blinkColor);
        
        if (weapon_index != -1 && hasWeapon)
            scrSpriteColored(weapon_index, 1 + (hopCount > 0), tx, ty + abs(hopSpeed * 2), image_xscale, image_yscale, blinkColor);
        
        if (shield_index != -1 && hasShield)
            scrSpriteColored(shield_index, shieldimg[1 + (hopCount > 0)], tx + shieldx[1 + (hopCount > 0)], ty + abs(hopSpeed * 2) + shieldy[1 + (hopCount > 0)], image_xscale, image_yscale, blinkColor);
    }
    else
    {
        scrSpriteColored(sprite_index, img, tx, ty, image_xscale, image_yscale, blinkColor);
        
        if (weapon_index != -1 && hasWeapon)
            scrSpriteColored(weapon_index, img, tx, ty, image_xscale, image_yscale, blinkColor);
        
        if (shield_index != -1 && hasShield)
            scrSpriteColored(shield_index, shieldimg[img], tx + shieldx[img], ty + shieldy[img], image_xscale, image_yscale, blinkColor);
    }
    
    _a = 0.65;
}

if (o35_Game.isInvisible == 0)
{
    if (hopCount != 0)
    {
        if (shield_index == s35_sLizardBracers_Equipped || shield_index == s35_sNagaBracers_Equipped)
        {
            draw_sprite_ext(sprite_index, 1 + (hopCount > 0), tx, ty + abs(hopSpeed * 2), 1, 1, 0, c_white, _a);
            
            if (_a != 1)
                scrSpriteColored(shield_index, 1 + (hopCount > 0), tx, ty + abs(hopSpeed * 2), 1, 1, blinkColor);
            
            draw_sprite_ext(shield_index, 1 + (hopCount > 0), tx, ty + abs(hopSpeed * 2), 1, 1, 0, c_white, _a);
        }
        else
        {
            if (shield_index != -1 && hasShield && shieldz[1 + (hopCount > 0)] == 0)
            {
                if (_a != 1)
                    scrSpriteColored(shield_index, shieldimg[1 + (hopCount > 0)], tx + shieldx[1 + (hopCount > 0)], ty + abs(hopSpeed * 2) + shieldy[1 + (hopCount > 0)], 1, 1, blinkColor);
                
                draw_sprite_ext(shield_index, shieldimg[1 + (hopCount > 0)], tx + shieldx[1 + (hopCount > 0)], ty + abs(hopSpeed * 2) + shieldy[1 + (hopCount > 0)], 1, 1, 0, c_white, _a);
            }
            
            draw_sprite_ext(sprite_index, 1 + (hopCount > 0), tx, ty + abs(hopSpeed * 2), 1, 1, 0, c_white, _a);
        }
        
        if (weapon_index != -1 && hasWeapon)
        {
            if (_a != 1)
                scrSpriteColored(weapon_index, 1 + (hopCount > 0), tx, ty + abs(hopSpeed * 2), 1, 1, blinkColor);
            
            draw_sprite_ext(weapon_index, 1 + (hopCount > 0), tx, ty + abs(hopSpeed * 2), 1, 1, 0, c_white, _a);
        }
        
        if (shield_index != -1 && hasShield && shieldz[1 + (hopCount > 0)] == 1)
        {
            if (_a != 1)
                scrSpriteColored(shield_index, shieldimg[1 + (hopCount > 0)], tx + shieldx[1 + (hopCount > 0)], ty + abs(hopSpeed * 2) + shieldy[1 + (hopCount > 0)], 1, 1, blinkColor);
            
            draw_sprite_ext(shield_index, shieldimg[1 + (hopCount > 0)], tx + shieldx[1 + (hopCount > 0)], ty + abs(hopSpeed * 2) + shieldy[1 + (hopCount > 0)], 1, 1, 0, c_white, _a);
        }
    }
    else
    {
        if (shield_index == s35_sLizardBracers_Equipped || shield_index == s35_sNagaBracers_Equipped)
        {
            draw_sprite_ext(sprite_index, img, tx, ty, 1, 1, 0, c_white, _a);
            draw_sprite_ext(shield_index, img, tx, ty, 1, 1, 0, c_white, _a);
        }
        else
        {
            if (shield_index != -1 && hasShield && shieldz[img] == 0)
                draw_sprite_ext(shield_index, shieldimg[img], tx + shieldx[img], ty + shieldy[img], 1, 1, 0, c_white, _a);
            
            if (!blinkToggle)
                scrSpriteColored(sprite_index, img, tx, ty, image_xscale, image_yscale, blinkColor);
            
            draw_sprite_ext(sprite_index, img, tx, ty, 1, 1, 0, c_white, _a);
        }
        
        if (weapon_index != -1 && hasWeapon)
            draw_sprite_ext(weapon_index, img, tx, ty, 1, 1, 0, c_white, _a);
        
        if (shield_index != -1 && hasShield && shieldz[img] == 1)
            draw_sprite_ext(shield_index, shieldimg[img], tx + shieldx[img], ty + shieldy[img], 1, 1, 0, c_white, _a);
    }
}

enum UnknownEnum
{
    Value_1 = 1,
    Value_3 = 3
}
