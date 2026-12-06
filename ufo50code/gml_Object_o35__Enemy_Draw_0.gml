var tx = round(x);
var ty = round(y);
var _my_frame = -1;

switch (state)
{
    case 3:
    case 4:
    case 5:
    case -99:
        _my_frame = img;
        break;
    
    case 0:
        _my_frame = 0;
        break;
    
    default:
        _my_frame = -1;
        break;
}

var _outline = true;
var _outlinecol = global.palette[21];
var _colorshift = -1;

if (isSapphire > 0)
{
    _outline = true;
    _outlinecol = global.palette[24];
    _colorshift = global.palette[4];
}

if (isPoisoned > 0)
{
    _outline = true;
    _outlinecol = global.palette[28 + ((current_time div 200) % 2)];
    _colorshift = global.palette[4];
}

if (isBurning > 0)
{
    var _cycle;
    _cycle[0] = 2;
    _cycle[1] = 3;
    _cycle[2] = 10;
    _cycle[3] = 18;
    _outline = true;
    _outlinecol = merge_color(c_black, global.palette[_cycle[(current_time div 200) % 4]], 0.75);
    _colorshift = global.palette[2];
}

if (isSlowed > 0)
{
    _outline = true;
    _outlinecol = global.palette[30];
    _colorshift = global.palette[4];
}

if (isSilenced > 0)
{
    _outline = true;
    _outlinecol = global.palette[16];
    _colorshift = global.palette[16];
}

if (_outline && !global.canDoShaders)
{
    gpu_set_fog(true, _outlinecol, 0, 1);
    draw_sprite_ext(sprite_index, _my_frame, tx, ty, image_xscale, image_yscale, 0, image_blend, 1);
    draw_sprite_ext(sprite_index, _my_frame, tx, ty, image_xscale, image_yscale, 0, image_blend, 1);
    draw_sprite_ext(sprite_index, _my_frame, tx, ty, image_xscale, image_yscale, 0, image_blend, 1);
    draw_sprite_ext(sprite_index, _my_frame, tx, ty, image_xscale, image_yscale, 0, image_blend, 1);
    gpu_set_fog(false, c_black, 0, 1);
}

if (!inForeground && hp > 0)
{
    if (global.canDoShaders)
        image_blend = c_gray;
    else
        gpu_set_fog(true, c_black, 0, 1);
}

if (isFlashing > 0 && (floor(current_time / 50) % 2) == 0)
    gpu_set_fog(true, flashingColor, 0, 1);

if (scr35_CurrAttackHasTrait("blockbreak") && animState <= 1)
{
    _colorshift = 16777215;
    _outlinecol = lerp(128, 0, (current_time div 100) % 2);
}

if (scr35_CurrAttackHasTrait("unstoppable") && animState <= 1)
{
    _colorshift = global.palette[3];
    _outlinecol = lerp(16711680, 0, ((current_time div 100) + 1) % 2);
}

if (_colorshift != -1 && global.canDoShaders)
{
    scrSpriteColored(sprite_index, _my_frame, tx, ty, image_xscale, image_yscale, merge_color(c_black, _outlinecol, 1 - (!inForeground * 0.5)));
    gpu_set_blendmode(bm_add);
    draw_sprite_ext(sprite_index, _my_frame, tx, ty, image_xscale, image_yscale, 0, merge_color(c_black, _colorshift, 1 - (!inForeground * 0.5)), 1);
    gpu_set_blendmode(bm_normal);
}
else
{
    draw_sprite_ext(sprite_index, _my_frame, tx, ty, image_xscale, image_yscale, 0, image_blend, 1);
}

gpu_set_fog(false, c_black, 0, 1);
image_blend = c_white;
