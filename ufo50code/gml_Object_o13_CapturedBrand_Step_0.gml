var _wall = collision_rectangle(x, y + 16, x + 1, y + 17, oJPlat____Floor, 0, 1);

if (_wall != -4)
    _wall = collision_rectangle(x + 16, y + 16, x + 17, y + 17, oJPlat____Floor, 0, 1);

if (_wall != -4)
    _wall = collision_rectangle(x + 32, y + 16, x + 33, y + 17, oJPlat____Floor, 0, 1);

if (_wall != -4)
    _wall = collision_rectangle(x - 16, y, x - 15, y + 1, oJPlat____Floor, 0, 1);

if (_wall != -4)
    _wall = collision_rectangle(x, y - 48, x + 1, y - 47, oJPlat____Floor, 0, 1);

if (_wall != -4)
    _wall = collision_rectangle(x + 16, y - 48, x + 17, y - 47, oJPlat____Floor, 0, 1);

if (_wall != -4)
    _wall = collision_rectangle(x + 32, y - 48, x + 33, y - 47, oJPlat____Floor, 0, 1);

if (_wall == -4)
{
    var newRobber = instance_create(x, y, o13_Robber);
    
    with (newRobber)
    {
        controller = 1;
        faceDirection = RIGHT;
        mode = STOP;
        sprite_index = s13_Brand;
        disableMovement = true;
        onWatch = false;
        hasGun = false;
    }
    
    with (o13_Game)
        ds_list_add(teamList[1], newRobber);
    
    instance_destroy();
    
    with (o13_Game)
        hitSwitch = true;
}
