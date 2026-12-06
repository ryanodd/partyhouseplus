draw_sprite(sPet_BG, 0, 0, 144 + bgZ);
draw_sprite(sPet_House, 1, 160, 16 + bgZ);

with (oPet_Item)
{
    if (active && inside && !foreground)
    {
        if (hasShadow)
        {
            if (shadowY != 0)
                draw_sprite(sPet_Shadow, 0, x, shadowY + other.bgZ);
            else
                draw_sprite(sPet_Shadow, 0, x, y + other.bgZ);
        }
        
        if (drawOn)
            draw_sprite(sprite_index, image_index, x, (y + other.bgZ) - z);
    }
}

with (oPet_Item)
{
    if (active && inside && foreground)
    {
        if (hasShadow)
        {
            if (shadowY != 0)
                draw_sprite(sPet_Shadow, 0, x, shadowY + other.bgZ);
            else
                draw_sprite(sPet_Shadow, 0, x, y + bgZ);
        }
        
        if (drawOn)
            draw_sprite(sprite_index, image_index, x, (y + other.bgZ) - z);
    }
}

with (oPet_TempObject)
{
    if (inside)
    {
        if (hasShadow)
            draw_sprite(sPet_Shadow, 0, x, y + other.bgZ);
        
        if (blinkOn)
            draw_sprite(sprite_index, image_index, x, (y + other.bgZ) - z);
    }
}

if (!scrPetInHouse())
{
    draw_sprite(sPet_House, 0, 160, bgZ + 16);
    
    if (frontDoorOpen)
        draw_sprite(sPet_HouseDoor, 1, 304, 144 + bgZ);
    else
        draw_sprite(sPet_HouseDoor, 0, 304, 144 + bgZ);
}

with (oPet_Item)
{
    if (active && !inside && background)
    {
        if (drawOn)
            draw_sprite(sprite_index, image_index, x, (y + other.bgZ) - z);
    }
}

if (tree > 0)
    draw_sprite(sPet_Tree, tree - 1, 88, 168 + bgZ);

if (numGold > 0 || numCherry > 0)
{
    draw_sprite(sPet_FlagPole, 0, 336, 96 + bgZ);
    flagTimer++;
    var _flagWave = false;
    
    if ((floor(flagTimer / 60) % 2) == 0)
        _flagWave = true;
    
    var _x = 336;
    var _y = 96 + bgZ;
    
    if (numGold > 0)
    {
        if (!_flagWave)
        {
            draw_sprite(sPet_Flag, 0, _x, _y);
            draw_sprite(sPet_FlagDetail, numGold - 1, _x + 32, _y + 8);
        }
        else
        {
            draw_sprite(sPet_Flag, 1, _x, _y);
        }
    }
    
    if (numCherry > 0)
    {
        _y += 28;
        
        if (!_flagWave)
        {
            draw_sprite(sPet_FlagCherry, 0, _x, _y);
            draw_sprite(sPet_FlagCherryDetail, numCherry - 1, _x + 32, _y + 8);
        }
        else
        {
            draw_sprite(sPet_FlagCherry, 1, _x, _y);
        }
    }
}

with (oPet_Item)
{
    if (active && !inside && !foreground && !background)
    {
        if (hasShadow)
        {
            if (shadowY != 0)
                draw_sprite(sPet_Shadow, 0, x, shadowY + other.bgZ);
            else
                draw_sprite(sPet_Shadow, 0, x, y + other.bgZ);
        }
        
        if (drawOn)
            draw_sprite(sprite_index, image_index, x, (y + other.bgZ) - z);
    }
}

with (oPet_TempObject)
{
    if (!inside)
    {
        if (hasShadow)
            draw_sprite(sPet_Shadow, 0, x, y + other.bgZ);
        
        if (blinkOn)
            draw_sprite(sprite_index, image_index, x, (y + other.bgZ) - z);
    }
}

if (tempY == 0)
{
    if (shadowY == -1)
        draw_sprite(sPet_Shadow, 0, x, y + other.bgZ);
    else
        draw_sprite(sPet_Shadow, 0, x, shadowY + other.bgZ);
}

if (dir == DIR_UP)
{
    if (carrySprite != -1)
        draw_sprite(carrySprite, image_index, x, y - 8 - z - tempY);
}

draw_sprite(sprite_index, image_index, x, y - z - tempY);

if (dir == DIR_DOWN && carrySprite != -1)
{
    draw_sprite(carrySprite, image_index, x, (y + 3) - z - tempY);
}
else if (dir != DIR_UP)
{
    if (carrySprite != -1)
    {
        if (dir == DIR_LEFT)
        {
            xFlip = -1;
            
            if (carrySprite == sPet_Book || carrySprite == sPet_BookOpen)
                xFlip = 1;
            
            draw_sprite_ext(carrySprite, image_index, x - 8, y - z - tempY, xFlip, image_yscale, image_angle, image_blend, image_alpha);
        }
        else
        {
            draw_sprite(carrySprite, image_index, x + 8, y - z - tempY);
        }
    }
}

with (oPet_Item)
{
    if (active && !inside && foreground)
    {
        if (hasShadow)
            draw_sprite(sPet_Shadow, 0, x, y + other.bgZ);
        
        if (drawOn)
            draw_sprite(sprite_index, image_index, x, (y + other.bgZ) - z);
    }
}

if (false && petDebugOn)
{
    var _n = 8;
    draw_text(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)) + _n, "STATE: " + string(state));
    _n += 8;
    draw_text(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)) + _n, "SUB: " + string(substate));
    _n += 8;
    draw_text(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)) + _n, "COUNTER: " + string(stateCounter));
    _n += 8;
    
    if (nodeDest != -1)
        draw_text(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)) + _n, "DEST: " + nodeName[nodeDest]);
    
    _n += 8;
    
    if (nodeNext != -1)
        draw_text(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)) + _n, "NEXT: " + nodeName[nodeNext]);
    
    _n += 8;
    draw_text(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)) + _n, "NEED: " + string(need));
    _n += 8;
    draw_text(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)) + _n, "FATIGUE: " + string(fatigue));
    _n += 8;
    draw_text(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)) + _n, "HUNGER: " + string(hunger));
    _n += 8;
    draw_text(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)) + _n, "POOP: " + string(poop));
}
