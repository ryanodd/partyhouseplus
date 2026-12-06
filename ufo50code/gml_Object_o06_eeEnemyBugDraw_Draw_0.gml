if (!in_view)
    exit;

var _head_type = sprite_index == s06_LadyBugHead || sprite_index == s06_RhinoHead || sprite_index == s06_RhinoHeadRed || sprite_index == s06_AntHead || sprite_index == s06_AntButt;
var _owner_depth = owner.depth;
var _z = owner.z;

if (!_head_type)
{
    depth = _owner_depth - 1;
}
else
{
    var _owner_aim_dir = owner.aimDir;
    var _angle_a = abs(angle_difference(_owner_aim_dir, 90));
    
    if (sprite_index != s06_AntButt)
    {
        if (_angle_a < 80)
            depth = _owner_depth + 2;
        else
            depth = _owner_depth - 2;
    }
    else if (_angle_a < 80)
    {
        depth = _owner_depth - 2;
    }
    else
    {
        depth = _owner_depth + 2;
    }
    
    image_blend = c_white;
    
    if (abs(angle_difference(_owner_aim_dir, 270)) <= 45)
    {
        image_index = 1;
    }
    else if (_angle_a < 45)
    {
        image_index = 1;
        
        if (sprite_index != s06_AntButt)
            image_blend = c_black;
    }
    else
    {
        image_index = 0;
    }
    
    if (x > owner.x)
        image_xscale = 1;
    else
        image_xscale = -1;
}

draw_sprite(sprite_index, image_index, x, y - _z);

if (_z != 0)
    exit;

if (_head_type)
    exit;

if (position_meeting(x, y, o06_RoughGrass))
    draw_sprite_ext(s06_InGrass, 0, x, y, 1 - (2 * sign((((x + y) div 8) % 2) == 0)), 1, 0, c_white, 1);
else if (position_meeting(x, y, o06_SandTrap))
    draw_sprite_ext(s06_InSand, 0, x, y, 1 - (2 * sign((((x + y) div 8) % 2) == 0)), 1, 0, c_white, 1);
