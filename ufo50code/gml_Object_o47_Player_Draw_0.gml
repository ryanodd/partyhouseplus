var cblu = global.palette[1];
var cyel = global.palette[3];
var cgre = global.palette[4];
var cred = global.palette[7];
var corange = global.palette[2];
var _xv = camera_get_view_x(view_get_camera(0));
var _yv = camera_get_view_y(view_get_camera(0));

if (hp > 0)
{
    if (!invincibleflash)
    {
        if (driftgrade >= 2)
        {
            if (driftgrade == 3)
            {
                trailSprite[6] = s47_CarTrail4;
                trailSprite[5] = s47_CarTrail4;
                trailSprite[4] = s47_CarTrail4;
                trailSprite[3] = s47_CarTrail3;
                trailSprite[2] = s47_CarTrail2;
                trailSprite[1] = s47_CarTrail1;
            }
            else
            {
                trailSprite[4] = s47_GreenTrail3;
                trailSprite[3] = s47_GreenTrail3;
                trailSprite[2] = s47_GreenTrail2;
                trailSprite[1] = s47_GreenTrail1;
            }
            
            if (!noControl)
            {
                for (var i = 2; i > 0; i--)
                {
                    if (trailFlash[i])
                        draw_sprite(trailSprite[i], trailIndex[i] + trailDrift[i], xTrail[i], yTrail[i]);
                }
            }
        }
        
        draw_self();
        
        if (pRelease)
            aimspritetimer = 15;
        
        var aimindex = 10;
        
        if (!noControl)
        {
            if (aimspritetimer)
            {
                aimindex = round(aim / 2);
                
                if (shoot || pshoot)
                    aimindex += 5;
                
                pshoot = shoot;
            }
        }
        
        var playery = y;
        
        if (sprite_index == s47_Player)
        {
            if (image_index >= 1)
                playery += 1;
            
            if (coopEnabled)
            {
                if (!player2flash)
                    draw_sprite(s47_PlayerAim, aimindex, x, playery - 3);
                
                draw_sprite(s47_PlayerAim, 10, x, playery);
            }
            else
            {
                draw_sprite(s47_PlayerAim, aimindex, x, playery);
            }
        }
        else if (sprite_index == s47_PlayerBrake)
        {
            if (image_index >= 1)
            {
                if (coopEnabled)
                {
                    if (!player2flash)
                        draw_sprite(s47_PlayerAimBrake, aimindex, x + 4, playery - 2);
                    
                    draw_sprite(s47_PlayerAimBrake, 10, x, playery);
                }
                else
                {
                    draw_sprite(s47_PlayerAimBrake, aimindex, x, playery);
                }
            }
            else if (coopEnabled)
            {
                if (!player2flash)
                    draw_sprite(s47_PlayerAim, aimindex, x + 4, playery - 2);
                
                draw_sprite(s47_PlayerAim, 10, x, playery);
            }
            else
            {
                draw_sprite(s47_PlayerAim, aimindex, x, playery);
            }
        }
        
        if (coopEnabled)
        {
            if (coopEnabledTime < 300)
            {
                player2flash += 1;
                
                if (player2flash > 2)
                    player2flash = -4;
                
                coopEnabledTime += 1;
                scrStringDrawCE(x, y - 32, "p2_explanation", 0);
            }
            else
            {
                player2flash = 0;
            }
        }
        
        aimspritetimer -= 1;
    }
    
    if (drift)
    {
        drifthold++;
        var _driftlevel = 0;
        
        if (drifthold > 70)
            _driftlevel = 3;
        else if (drifthold > 40)
            _driftlevel = 2;
        else if (drifthold > 5)
            _driftlevel = 1;
        
        driftincrement = -0.25;
        
        if (_driftlevel == 1)
            driftincrement = 0.75;
        else if (_driftlevel == 2)
            driftincrement = 2;
        else if (_driftlevel == 3)
            driftincrement = 4;
        
        driftgauge = approach(driftgauge, 320, driftincrement);
        
        if (driftgauge < 0)
            driftgauge = 0;
        
        var dfx1 = x - 20;
        var dfy1 = y - 2;
        var dfx2 = x - 9;
        var dfy2 = y + 4;
        
        for (var i = 0; i < _driftlevel; i++)
        {
            draw_sprite(s47_DriftYellow, driftfxframe, dfx1 - (i * 12), dfy1);
            draw_sprite(s47_DriftYellow, driftfxframe, dfx2 - (i * 12), dfy2);
        }
        
        driftfxframe += 0.5;
        driftfxframe %= 4;
    }
    else
    {
        drifthold = 0;
        draw_set_color(c_white);
        driftincrement *= 0.9;
        
        if (driftincrement < 0.2)
            driftincrement = 0;
        
        driftgauge = approach(driftgauge, 320, driftincrement);
        
        if (driftincrement <= 0)
        {
            if (!noControl && !instance_exists(o47_BossExplosion))
                driftgauge = approach(driftgauge, 1, driftDecrementRate);
            
            driftfxframe = 0;
        }
        
        pdriftgauge = approach(pdriftgauge, driftgauge, 5);
    }
}
else if (credit <= 0)
{
    scrStringDrawCE(192, 96, "game_over", 4);
}

var _yHud = _yv + 192;
var _cb = 0;
draw_rectangle_color(_xv, _yHud, _xv + 384, _yHud + 24, _cb, _cb, _cb, _cb, 0);
var driftgaugedraw = ceil(driftgauge / 9) * 9;

if (driftgauge < 2)
    driftgaugedraw = 0;

var dgx = (camera_get_view_x(view_get_camera(0)) + 32) - 5;
var dgy = camera_get_view_y(view_get_camera(0)) + 210;
var barwidth = 7;
var dbwhite = clamp(driftgaugedraw, 0, gauge1);
var dbgreen = clamp(driftgaugedraw, gauge1, gauge2);
var dbred = clamp(driftgaugedraw, gauge2, gauge3);

for (var i = 0; i < barwidth; i++)
{
    draw_line_color(dgx + gauge2 + i, dgy - i, dgx + dbred + i, dgy - i, cred, cred);
    draw_line_color(dgx + gauge1 + i, dgy - i, dgx + dbgreen + i, dgy - i, cgre, cgre);
    draw_line_color(dgx + i, dgy - i, dgx + dbwhite + i, dgy - i, cblu, cblu);
}

draw_line_color((dgx - 1) + gauge2, dgy + 1, (dgx - 1) + gauge3, dgy + 1, cred, cred);
draw_line_color((dgx - 1) + gauge1, dgy + 1, (dgx - 1) + gauge2, dgy + 1, cgre, cgre);
draw_line_color(dgx - 1, dgy + 1, (dgx - 1) + gauge1, dgy + 1, cblu, cblu);
var pdriftgaugedraw = ceil(pdriftgauge / 9) * 9;

if (pdriftgauge < 2)
    pdriftgaugedraw = 0;

if (driftflash)
{
    draw_set_color(c_white);
    
    for (var i = 0; i < barwidth; i++)
        draw_line(dgx + pdriftgaugedraw + i, dgy - i, dgx + driftgaugedraw + i, dgy - i);
}

draw_set_color(c_black);

for (var i = 1; i < 37; i++)
{
    draw_line((dgx - 3) + (9 * i), dgy + 1, dgx + 5 + (9 * i), dgy - 7);
    draw_line((dgx - 2) + (9 * i), dgy + 1, dgx + 6 + (9 * i), dgy - 7);
    draw_line((dgx - 1) + (9 * i), dgy + 1, dgx + 7 + (9 * i), dgy - 7);
}

for (var i = 1; i <= 12; i++)
    draw_line_color((dgx - 3) + (9 * i), dgy + 1, dgx + 5 + (9 * i), dgy - 7, cblu, cblu);

for (var i = 13; i <= 24; i++)
    draw_line_color((dgx - 3) + (9 * i), dgy + 1, dgx + 5 + (9 * i), dgy - 7, cgre, cgre);

for (var i = 25; i <= 36; i++)
    draw_line_color((dgx - 3) + (9 * i), dgy + 1, dgx + 5 + (9 * i), dgy - 7, cred, cred);

draw_set_color(c_white);
pscoredrawn = round(approach(pscoredrawn, pscore, clamp((pscore - pscoredrawn) / 10, 2, pscore)));
var pointsString = string_format(pscoredrawn, 7, 0);
pointsString = string_replace_all(pointsString, " ", "0");
draw_text(dgx + 8, _yHud + 4, pointsString);

if (!opening)
{
    if (driftgrade <= 1)
    {
        nodrifttimer += 1;
        
        if (nodrifttimer > 45)
        {
            if (drifttextflash > 0 && !noControl && global.cheatID != 2)
                scrStringDrawCE(192, _yHud + 4, "drift_explanation", 4);
            
            drifttextflash += 1;
            
            if (drifttextflash > 45)
                drifttextflash = -45;
        }
    }
    else
    {
        nodrifttimer = 0;
        drifttextflash = 0;
    }
}

draw_set_halign(fa_right);
scrStringDrawVal(dgx + 329, _yHud + 4, "1up", credit);
draw_set_halign(fa_left);
