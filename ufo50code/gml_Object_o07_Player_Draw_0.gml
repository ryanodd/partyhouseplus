if (instance_exists(oDCut))
    exit;

if (o07__Game.introPlaying != 0)
    exit;

if (o07__Game.state == UnknownEnum.Value_m99 || respawnCount > 30)
    exit;

if (flip || flipqueue == -1)
    yscale = -1;

if (!flip || flipqueue == 1)
    yscale = 1;

var _drawX = floor(x);
var _drawY = floor(y) - yscale;
var xscale = faceLeft ? -1 : 1;
var img = image_index;
imgTorso = 0;

if (instance_exists(oTextBox))
{
    img = imgFreeze;
    imgTorso = 0;
}

if (tumbled)
{
    if ((xprevious div 16) != (x div 16))
        drawRotate += (sign(hspd) * 90);
}
else
{
    drawRotate = 0;
}

if (!crouching)
{
    if (blinkToggle || o07__Game.state != 0)
        draw_sprite_ext(sprite_index, img, _drawX, _drawY, xscale, yscale, drawRotate, image_blend, image_alpha);
}

if (dead || stunned || (elecCount > 20 && o07__Game.state != 1) || sprite_index == s07_pFace || sprite_index == s07_pTeleExit || sprite_index == s07_pTeleEnter || sprite_index == s07_pWalkIn || sprite_index == s07_pRead || sprite_index == s07_pDead || sprite_index == s07_pRespawn)
    exit;

scrGetInput(0);

if (!instance_exists(oTextBox) && o07__Game.state == 0)
{
    imgTorso = 0;
    
    if (flip)
    {
        if (aimVert == 1)
            imgTorso = 1;
        else if (aimVert == -1 && !crouching)
            imgTorso = 2;
    }
    else if (aimVert == -1)
    {
        imgTorso = 1;
    }
    else if (aimVert == 1 && !crouching)
    {
        imgTorso = 2;
    }
    
    if (crouching)
        imgTorso = 3;
}

if (blinkToggle || o07__Game.state != 0)
{
    draw_sprite_ext(sprTorso, imgTorso, _drawX, _drawY, xscale, yscale, drawRotate, image_blend, image_alpha);
    
    if (o07__Game.modSlot[2] == 2)
    {
        if ((floor(current_time * 0.2) % 2) == 1)
            scrSpriteColored(s07_pTorsoH, imgTorso, _drawX, _drawY, xscale, yscale, global.palette[3]);
        
        if (instance_exists(leechFrom))
        {
            leechPosX = lerp(leechPosX, leechFrom.x, 0.5);
            leechPosY = lerp(leechPosY, leechFrom.y, 0.5);
        }
        
        if (!scr07_CheckDrawOkay() && (instance_exists(leechFrom) || leechNum > 0))
        {
            var _dir = round(point_direction(x, y, leechPosX, leechPosY) / 90) * 90;
            _dir -= angle_difference(_dir, point_direction(x, y, leechPosX, leechPosY + lerp(-90, 90, flip)));
            var _x = round(x) + lengthdir_x(8, _dir);
            var _y = round(y) + lengthdir_y(8, _dir);
            var _f = 0;
            var _dist = 8;
            var _chainCount = max((point_distance(_x, _y, leechPosX, leechPosY) / _dist) * 2, 8);
            
            repeat (_chainCount)
            {
                _x = _x + lengthdir_x(_dist, _dir);
                _y = _y + lengthdir_y(_dist, _dir);
                _dir = round((_dir - (angle_difference(_dir, point_direction(_x, _y, leechPosX, leechPosY)) / 3)) / 22.5) * 22.5;
                
                if (floor(leechNum) == _f || ceil(leechNum) == _f || floor(leechNum) == (_f + 1) || ceil(leechNum) == (_f + 1))
                    draw_sprite(s07_LeechSparkSiphon, (floor(_dir / 45) * 4) + floor(((current_time * 0.02) + _f) % 4), _x, _y);
                else if ((_f % 2) == 1)
                    draw_sprite(s07_LeechSpark, (floor(_dir / 45) * 4) + floor(((current_time * 0.02) + _f) % 4), _x, _y);
                
                if (point_distance(_x, _y, leechPosX, leechPosY) <= (_dist * 2))
                    break;
                
                _f++;
            }
        }
        else
        {
            leechPosX = x;
            leechPosY = y;
        }
    }
}

enum UnknownEnum
{
    Value_m99 = -99
}
