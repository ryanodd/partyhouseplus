with (o38_Ladder)
{
    var _walltreat = instance_place(x, y, o38_Walltreat);
    
    with (_walltreat)
        instance_destroy();
}

with (o38_Door)
{
    var _side = scrChoose(-1, 1);
    var _x = x + (16 * _side);
    var _y = y + 16;
    
    if (!place_meeting(_x, _y, oBlockPar))
        _x -= (32 * _side);
    
    if (!position_meeting(_x + 8, _y - 8, oBlockPar))
        instance_create(_x, _y, o38_LandingPad);
    
    init = true;
}

with (o38_Pistoner)
{
    var _walltreat = instance_place(x, y, o38_Walltreat);
    
    with (_walltreat)
        instance_destroy();
    
    if (place_meeting(x, y, o38_Ladder) || place_meeting(x, y, o38__obstacleA))
        instance_destroy();
}

with (o38_LandingPad)
{
    if (collision_rectangle(x - 8, y, x + 24, y + 8, o38_LandingPad, 0, 1) || place_meeting(x, y, o38_Ladder) || place_meeting(x, y, o38__obstacleA))
    {
        instance_destroy();
    }
    else
    {
        var _walltreat = instance_place(x, y, o38_Walltreat);
        
        with (_walltreat)
            instance_destroy();
        
        visible = true;
    }
}

with (o38_BlockHotB)
{
    if (place_meeting(x, y, o38_Ladder) || place_meeting(x, y, o38_Pistoner) || place_meeting(x - 16, y, o38_BlockHotB) || place_meeting(x + 16, y, o38_BlockHotB))
        exit;
}

with (o38_Acid)
{
    if (place_meeting(x, y + 16, o38_Ladder))
        instance_destroy();
    else
        visible = true;
}

with (o38_Cogger)
{
    var _validSpawn = true;
    
    if (place_meeting(x, y, o38_Ladder) || place_meeting(x, y, o38_Star) || place_meeting(x, y, o38_Door) || place_meeting(x, y, o38_LandingPad) || place_meeting(x, y, o38_Egg) || place_meeting(x, y, o38_Fakewall) || place_meeting(x, y, oEnemy) || place_meeting(x, y, o38__obstacleA))
    {
        _validSpawn = false;
        instance_destroy();
    }
    
    if (_validSpawn)
    {
        var _block = instance_create(x, y, oBlockSq);
        _block.visible = false;
    }
}

with (o38_Mag)
{
    var xx = x;
    var _fin = false;
    
    while (!_fin)
    {
        xx += (16 * face);
        var _box = instance_place(xx, y, o38_BlockFragile);
        
        with (_box)
            instance_destroy();
        
        var omag = instance_place(xx, y, o38_Mag);
        
        if (instance_exists(omag))
        {
            instance_destroy();
            break;
        }
        
        var _player = instance_place(xx, y, oPlayer);
        
        if (instance_exists(_player))
        {
            instance_destroy();
            break;
        }
        
        if (place_meeting(xx, y, oBlockPar))
            _fin = true;
        
        size++;
        
        if (size > 20)
        {
            instance_destroy();
            break;
        }
    }
    
    size--;
    x1 = x + (8 * face);
    x2 = x1 + (16 * size * face);
}

with (o38_eWallcrab)
{
    if (place_meeting(x - 8, y, oBlockPar))
        face = 1;
}

with (o38_eTurret)
{
    var _validSpawn = true;
    
    if (place_meeting(x - 16, y, o38_eTurret))
    {
        _validSpawn = false;
        instance_destroy();
    }
    
    if (_validSpawn)
    {
        var _block = instance_place(x - 16, y, o38_BlockFragile);
        
        with (_block)
        {
            armed = false;
            instance_destroy();
        }
        
        _block = instance_place(x + 16, y, o38_BlockFragile);
        
        with (_block)
        {
            armed = false;
            instance_destroy();
        }
        
        if (place_meeting(x - 8, y, oBlockPar))
        {
            aim = 0;
            face = 1;
        }
    }
}

with (o38_eCorek)
{
    var _validSpawn = true;
    
    if (place_meeting(x - 16, y, o38_BlockLoose) || place_meeting(x + 16, y, o38_BlockLoose))
    {
        instance_destroy();
        _validSpawn = false;
    }
    
    if (_validSpawn)
    {
        if (place_meeting(x - 16, y, oBlockPar))
        {
            face = 1;
            aim = 315;
        }
    }
}

with (o38_eFlyNest)
{
    if (place_meeting(x, y, o38_Star) || place_meeting(x, y, oEnemy))
        instance_destroy();
    else
        visible = true;
}

with (o38_Egg)
{
    if (place_meeting(x, y, oEnemy))
        instance_destroy();
}
