if (dashTimer && dashDir != UP && dashDir != UP_LEFT && dashDir != UP_RIGHT)
{
    if ((dashTimer % 3) == 0)
        scrSpriteColored(sprite_index, image_index - 3, x - (6 * deltaX), y - (6 * deltaY), image_xscale, 1, global.palette[17]);
    
    if ((dashTimer % 2) == 0)
        scrSpriteColored(sprite_index, image_index - 2, x - (4 * deltaX), y - (4 * deltaY), image_xscale, 1, global.palette[9]);
    
    scrSpriteColored(sprite_index, image_index - 1, x - (2 * deltaX), y - (2 * deltaY), image_xscale, 1, 16777215);
}

shieldDegree += 5;

if (shieldDegree >= 360)
    shieldDegree -= 360;

if (shieldUses > 0)
{
    draw_sprite(s30_ShieldParticle, 0, x + 16 + (24 * dcos(shieldDegree)), (y + 16) - (20 * dsin(shieldDegree)));
    draw_sprite(s30_ShieldParticle, 1, x + 16 + (24 * dcos(shieldDegree - 15)), (y + 16) - (20 * dsin(shieldDegree - 15)));
    
    if (shieldUses >= 2)
        draw_sprite(s30_ShieldParticle, 1, x + 16 + (24 * dcos(shieldDegree - 30)), (y + 16) - (20 * dsin(shieldDegree - 30)));
}

if (deflectUses > 0)
{
    var oppDegree = shieldDegree + 180;
    
    if (oppDegree >= 360)
        oppDegree -= 360;
    
    draw_sprite(s30_ShieldParticle2, 0, x + 16 + (24 * dcos(oppDegree)), (y + 16) - (20 * dsin(oppDegree)));
    draw_sprite(s30_ShieldParticle2, 1, x + 16 + (24 * dcos(oppDegree - 15)), (y + 16) - (20 * dsin(oppDegree - 15)));
    
    if (deflectUses >= 2)
        draw_sprite(s30_ShieldParticle2, 1, x + 16 + (24 * dcos(oppDegree - 30)), (y + 16) - (20 * dsin(oppDegree - 30)));
}

draw_sprite(s30_Shadow, 0, x, y + 2);

if (hurtTimer && (hurtTimer % 3) == 0 && !dashTimer && !dashCoolDown)
    scrSpriteColored(sprite_index, image_index, x, y, image_xscale, 1, 16777215);
else
    draw_self();

if (dashTimer && (dashDir == UP || dashDir == UP_LEFT || dashDir == UP_RIGHT))
{
    scrSpriteColored(sprite_index, image_index - 1, x - (2 * deltaX), y - (2 * deltaY), image_xscale, 1, 16777215);
    
    if ((dashTimer % 2) == 0)
        scrSpriteColored(sprite_index, image_index - 2, x - (4 * deltaX), y - (4 * deltaY), image_xscale, 1, global.palette[9]);
    
    if ((dashTimer % 3) == 0)
        scrSpriteColored(sprite_index, image_index - 3, x - (6 * deltaX), y - (6 * deltaY), image_xscale, 1, global.palette[17]);
}

if (noMineTimer)
{
    noMineTimer--;
    
    if ((round(noMineTimer / 8) % 2) == 1)
        draw_sprite(s30_NoMines, 0, x + 12, y - 8);
}
