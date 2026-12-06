if (drowned)
{
    isFlickering = true;
    
    if (drownTimer <= 35)
        scrFlicker(id, -1, 4, 4, x, y, 1, 1, 0);
    else if (drownTimer <= 70)
        scrFlicker(id, -1, 2, 8, x, y, 1, 1, 0);
}
else if (fogged)
{
    isFlickering = true;
    
    if (fogTimer <= 50)
        scrFlicker(id, -1, 4, 4, x, y, 1, 1, 0);
    else if (fogTimer <= 100)
        scrFlicker(id, -1, 2, 8, x, y, 1, 1, 0);
}
else if (selected)
{
    isFlickering = true;
    flickerTimer++;
    timeSpentFlickering++;
    
    if (flickerFlag)
        numFlickerFrames = 8;
    else
        numFlickerFrames = 24;
    
    if (flickerTimer >= numFlickerFrames)
    {
        flickerFlag = !flickerFlag;
        flickerTimer = 0;
    }
    
    if (!flickerFlag)
    {
        if (size == UnknownEnum.Value_64)
            draw_sprite(s33_Shadow, 0, x, y + 2);
        else if (size == UnknownEnum.Value_32)
            draw_sprite(s33_Shadow, 1, x, y + 2);
        else if (size == UnknownEnum.Value_16)
            draw_sprite(s33_Shadow, 2, x, y + 2);
        
        draw_sprite(sprite_index, image_index, x, y);
    }
}
else if (bolstered && bolsterTimer)
{
    if (size == UnknownEnum.Value_64)
        draw_sprite(s33_Shadow, 0, x, y + 2);
    else if (size == UnknownEnum.Value_32)
        draw_sprite(s33_Shadow, 1, x, y + 2);
    else if (size == UnknownEnum.Value_16)
        draw_sprite(s33_Shadow, 2, x, y + 2);
    
    isFlickering = true;
    scrFlicker(id, global.palette[3], 8, 8, x, y, 1, 1, 0);
}
else if (poisoned && poisonTimer)
{
    if (size == UnknownEnum.Value_64)
        draw_sprite(s33_Shadow, 0, x, y + 2);
    else if (size == UnknownEnum.Value_32)
        draw_sprite(s33_Shadow, 1, x, y + 2);
    else if (size == UnknownEnum.Value_16)
        draw_sprite(s33_Shadow, 2, x, y + 2);
    
    isFlickering = true;
    scrFlicker(id, global.palette[12], 8, 8, x, y, 1, 1, 0);
}
else if (hurtTotal > 0 && hurtTimer)
{
    if (size == UnknownEnum.Value_64)
        draw_sprite(s33_Shadow, 0, x, y + 2);
    else if (size == UnknownEnum.Value_32)
        draw_sprite(s33_Shadow, 1, x, y + 2);
    else if (size == UnknownEnum.Value_16)
        draw_sprite(s33_Shadow, 2, x, y + 2);
    
    isFlickering = true;
    scrFlickerExt(sprite_index, image_index, global.palette[10], 8, 8, x, y, 1, 1, 0, 1);
}
else if (hurtTotal < 0 && hurtTimer)
{
    if (size == UnknownEnum.Value_64)
        draw_sprite(s33_Shadow, 0, x, y + 2);
    else if (size == UnknownEnum.Value_32)
        draw_sprite(s33_Shadow, 1, x, y + 2);
    else if (size == UnknownEnum.Value_16)
        draw_sprite(s33_Shadow, 2, x, y + 2);
    
    isFlickering = true;
    scrFlicker(id, global.palette[14], 8, 8, x, y, 1, 1, 0);
}
else
{
    if (size == UnknownEnum.Value_64)
        draw_sprite(s33_Shadow, 0, x, y + 2);
    else if (size == UnknownEnum.Value_32)
        draw_sprite(s33_Shadow, 1, x, y + 2);
    else if (size == UnknownEnum.Value_16)
        draw_sprite(s33_Shadow, 2, x, y + 2);
    
    isFlickering = false;
    draw_self();
}

if (thinking)
{
    if ((floor(timer / 16) % 2) == 0)
        draw_sprite(s33_Stats, 6, pX - 8, pY - 8);
}
else if (stunned && (showStun || stunTimer))
{
    draw_sprite(s33_Stunned, floor(timer / 8) % 3, pX, pY);
}

if (showHP || hurtTimer || bolsterTimer || (poisonTimer && !flickerFlag))
{
    if (!poisoned)
    {
        var hpAngle = 180;
        
        for (var i = 0; i < hp; i++)
        {
            if (radius == 31)
                hpAngle += 15;
            
            if (radius == 15)
                hpAngle += 20;
            
            if (radius == 7)
                hpAngle += 30;
            
            var hpX = (((radius + 6) * dcos(hpAngle)) + x + radius) - 8;
            var hpY = (((radius + 6) * dsin(hpAngle)) + y + radius) - 8;
            var _roundedHPX;
            
            if ((hpX - floor(hpX)) < 0.5)
                _roundedHPX = floor(hpX);
            else
                _roundedHPX = ceil(hpX);
            
            var _roundedHPY;
            
            if ((hpY - floor(hpY)) < 0.5)
                _roundedHPY = floor(hpY);
            else
                _roundedHPY = ceil(hpY);
            
            draw_sprite(s33_Stats, 0, _roundedHPX, _roundedHPY);
        }
        
        if (hurtTotal < 0)
        {
            for (var i = hp; i > (hp + hurtTotal); i--)
            {
                var hpX = (((radius + 6) * dcos(hpAngle)) + x + radius) - 8;
                var hpY = (((radius + 6) * dsin(hpAngle)) + y + radius) - 8;
                var _roundedHPX;
                
                if ((hpX - floor(hpX)) < 0.5)
                    _roundedHPX = floor(hpX);
                else
                    _roundedHPX = ceil(hpX);
                
                var _roundedHPY;
                
                if ((hpY - floor(hpY)) < 0.5)
                    _roundedHPY = floor(hpY);
                else
                    _roundedHPY = ceil(hpY);
                
                draw_sprite(s33_Stats, 2, _roundedHPX, _roundedHPY);
                
                if (radius == 31)
                    hpAngle -= 15;
                
                if (radius == 15)
                    hpAngle -= 20;
                
                if (radius == 7)
                    hpAngle -= 30;
            }
        }
    }
    else if (poisoned)
    {
        var poisonX = (((radius + 6) * -0.766044443118978) + x + radius) - 8;
        var poisonY = (((radius + 6) * -0.6427876096865393) + y + radius) - 8;
        draw_sprite(s33_Stats, 3, true_round(poisonX), true_round(poisonY));
    }
    
    if (bolstered)
    {
        var hpAngle = 25;
        
        for (var i = 0; i < bolstered; i++)
        {
            if (radius == 31)
                hpAngle += 15;
            
            if (radius == 15)
                hpAngle += 20;
            
            if (radius == 7)
                hpAngle += 30;
            
            var hpX = (((radius + 6) * dcos(hpAngle)) + x + radius) - 8;
            var hpY = (((radius + 6) * dsin(hpAngle)) + y + radius) - 8;
            draw_sprite(s33_Stats, 4, true_round(hpX), true_round(hpY));
        }
    }
}

if (hurtTimer && hurtTotal != 0)
{
    with (numFX)
    {
        visible = true;
        hurtX = other.hurtX;
        hurtY = other.hurtY;
        hurtDelta = other.hurtDelta;
        hurtTotal = other.hurtTotal;
        
        if (hurtTotal > 0)
        {
            scrSetFont(global.fontDefault);
            draw_set_color(c_white);
            draw_text(true_round(other.hurtX - 4), true_round((hurtY + hurtDelta) - 4) + 1, string(hurtTotal));
        }
        else if (hurtTotal < 0)
        {
            scrSetFont(global.fontDefault);
            draw_set_color(global.palette[14]);
            draw_text(true_round(hurtX - 8), true_round((hurtY + hurtDelta) - 4) + 1, "+" + string(abs(hurtTotal)));
        }
    }
}
else
{
    with (numFX)
        visible = false;
}

if (instance_exists(o33_Game) && o33_Game.state != o33_Game.STATE_ENDING && o33_Game.fogMargin > 0)
{
    if (!point_in_rectangle(pX, pY, o33_Game.fogMargin, o33_Game.fogMargin, room_width - o33_Game.fogMargin - 1, room_height - o33_Game.fogMargin - 1))
        draw_sprite_ext(sprite_index, image_index, x, y, 1, 1, 0, global.palette[o33_Game.FOG_COLOR], o33_Game.FOG_ALPHA[o33_Game.fogAlpha]);
}

enum UnknownEnum
{
    Value_16 = 16,
    Value_32 = 32,
    Value_64 = 64
}
