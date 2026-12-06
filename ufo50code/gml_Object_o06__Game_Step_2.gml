if (global.g06_inCutscene)
    exit;

if (doIntroCutscene)
{
    doIntroCutscene = false;
    global.g06_inCutscene = true;
    instance_create(0, 0, oCutsceneControl);
    exit;
}

if (!instance_exists(oCamera))
{
    global.g06_direction_limit = 45;
    
    with (instance_create(x, y, oCamera))
    {
        is_lerping = true;
        lerp_to_x = x;
        lerp_to_y = y;
        lerp_type = 3;
        lerp_speed = 0.2;
        object_to_follow = o06_ScrollBall;
    }
}

var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));
var _margin = 96;
t_instance_control = ++t_instance_control % 2;

switch (t_instance_control)
{
    case 0:
        with (o06__BogeyParent)
            in_view = scrOnScreenDefined(_xview, _yview, _margin);
        
        with (o06_FlowerJump)
            visible = scrOnScreenDefined(_xview, _yview, _margin);
        
        break;
    
    case 1:
        with (o06_eeEnemyBugDraw)
            in_view = scrOnScreenDefined(_xview, _yview, _margin);
        
        with (o06_zzNPC)
            in_view = scrOnScreenDefined(_xview, _yview, _margin);
        
        with (o06_pPowerUp)
            visible = scrOnScreenDefined(_xview, _yview, _margin);
        
        break;
}

_margin = 128;
var _need_to_recheck_visibility = false;
var _bush_block = collision_rectangle(_xview - _margin, _yview - _margin, _xview + 384 + _margin, _yview + 216 + _margin, o06_BushBlock, false, false);

with (_bush_block)
{
    for (var j = 0; j < image_yscale; j++)
    {
        var _y = y + (j * 16);
        
        for (var i = 0; i < image_xscale; i++)
        {
            var _x = x + (i * 16);
            instance_create(_x, _y, o06_Bush);
        }
    }
    
    _need_to_recheck_visibility = true;
    instance_destroy();
}

if (_need_to_recheck_visibility)
{
    with (o06_Birdie)
    {
        if (!place_meeting(x, y, o06_Bush))
            continue;
        
        sprite_index = s06_BirdieFly;
        visible = false;
    }
    
    with (o06_eRhinoBeetle)
    {
        if (!place_meeting(x, y, o06_Bush))
            continue;
        
        myBody.visible = false;
        myHead.visible = false;
    }
}
