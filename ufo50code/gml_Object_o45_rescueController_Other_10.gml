with (o45_rescueEntity)
    instance_destroy();

var _GEN = id;
MAP_WIDTH = 15;
MAP_HEIGHT = 13;
var TILE_FLOOR = 0;
var TILE_WALL = -1;
var TILE_WALL_BLANK = -2;
var TILE_CAGE_BARS = -3;
ds_grid_resize(MAP, MAP_WIDTH, MAP_HEIGHT);
ds_grid_clear(MAP, TILE_WALL);
astar = mp_grid_create(0, 0, MAP_WIDTH, MAP_HEIGHT, 1, 1);
var _atx = floor((scrIRandomRange(0, MAP_WIDTH - 1) * 0.5) + (MAP_WIDTH * 0.25));
var _aty = MAP_HEIGHT - 1;
var _xdivs = 3;
var _ydivs = 3;
var _roomlist = [];
var _k = 0;
var _koffset = scrIRandomRange(0, _xdivs);
var _kprev = -1;

repeat (6)
{
    var _a = scrChoose(1, 2);
    _roomlist[_k] = {};
    var _n = _roomlist[_k];
    _n.w = scrIRandomRange(_a, floor(MAP_WIDTH / _xdivs) - 1);
    _n.h = scrIRandomRange(abs(_a - 3), floor(MAP_HEIGHT / _ydivs) - 1);
    _n.x = (((_k + _koffset) % _xdivs) * floor(MAP_WIDTH / _xdivs)) + scrIRandomRange(0, floor(MAP_WIDTH / _xdivs) - (_n.w + 2)) + scrChoose(0, 1);
    _n.y = (((_k + _koffset) div _xdivs) * floor(MAP_HEIGHT / _ydivs)) + scrIRandomRange(0, floor(MAP_HEIGHT / _ydivs) - (_n.h + 2)) + scrChoose(0, 1);
    ds_grid_set_region(MAP, _n.x, _n.y, _n.x + _n.w, _n.y + _n.h, _k);
    
    if (_kprev != -1)
    {
        var _p = _roomlist[_kprev];
        var i = min(struct_get_from_hash(_n, variable_get_hash("y")) + floor(struct_get_from_hash(_n, variable_get_hash("h")) * 0.5), struct_get_from_hash(_p, variable_get_hash("y")) + floor(struct_get_from_hash(_p, variable_get_hash("h")) * 0.5));
        
        while (i < max(struct_get_from_hash(_n, variable_get_hash("y")) + ceil(struct_get_from_hash(_n, variable_get_hash("h")) * 0.5), struct_get_from_hash(_p, variable_get_hash("y")) + ceil(struct_get_from_hash(_p, variable_get_hash("h")) * 0.5)))
        {
            if (ds_grid_get(MAP, clamp(struct_get_from_hash(_n, variable_get_hash("x")) + floor(struct_get_from_hash(_n, variable_get_hash("w")) * 0.5), 1, MAP_WIDTH - 2), i) == -1)
                ds_grid_set(MAP, clamp(struct_get_from_hash(_n, variable_get_hash("x")) + floor(struct_get_from_hash(_n, variable_get_hash("w")) * 0.5), 1, MAP_WIDTH - 2), i, TILE_FLOOR);
            
            i++;
        }
        
        i = min(struct_get_from_hash(_n, variable_get_hash("x")) + floor(struct_get_from_hash(_n, variable_get_hash("w")) * 0.5), struct_get_from_hash(_p, variable_get_hash("x")) + floor(struct_get_from_hash(_p, variable_get_hash("w")) * 0.5));
        
        while (i < max(struct_get_from_hash(_n, variable_get_hash("x")) + ceil(struct_get_from_hash(_n, variable_get_hash("w")) * 0.5), struct_get_from_hash(_p, variable_get_hash("x")) + ceil(struct_get_from_hash(_p, variable_get_hash("w")) * 0.5)))
        {
            if (ds_grid_get(MAP, i, clamp(struct_get_from_hash(_p, variable_get_hash("y")) + floor(struct_get_from_hash(_p, variable_get_hash("h")) * 0.5), 1, MAP_HEIGHT - 2)) == -1)
                ds_grid_set(MAP, i, clamp(struct_get_from_hash(_p, variable_get_hash("y")) + floor(struct_get_from_hash(_p, variable_get_hash("h")) * 0.5), 1, MAP_HEIGHT - 2), TILE_FLOOR);
            
            i++;
        }
    }
    
    _koffset += scrChoose(0, 0, 1);
    _kprev = _k;
    _k = (_k + 1) % (_xdivs * _ydivs);
}

var _cage = false;
var _cagepos;
_cagepos[0] = -1;
_cagepos[1] = -1;
var _floodfill_queue = ds_queue_create();
var _floodcheck = [[]];
var _trace = "";

for (var _y = 0; _y < (MAP_HEIGHT - 1); _y++)
{
    for (var _x = 0; _x < (MAP_WIDTH - 1); _x++)
    {
        if (ds_grid_get(MAP, _x, _y) == TILE_WALL)
        {
            _floodcheck[_x][_y] = 0;
            _trace += "0";
        }
        else
        {
            _floodcheck[_x][_y] = 1;
            
            if (ds_queue_size(_floodfill_queue) == 0)
            {
                ds_queue_enqueue(_floodfill_queue, [_x, _y]);
                _trace += "*";
            }
            else
            {
                _trace += "1";
            }
        }
    }
    
    _trace = "";
}

while (ds_queue_size(_floodfill_queue) > 0)
{
    var _dq = ds_queue_dequeue(_floodfill_queue);
    var _x = _dq[0];
    var _y = _dq[1];
    _floodcheck[_x][_y] = 2;
    
    if (_x < (array_length(_floodcheck) - 1) && _floodcheck[_x + 1][_y] == 1)
        ds_queue_enqueue(_floodfill_queue, [_x + 1, _y]);
    
    if (_x > 0 && _floodcheck[_x - 1][_y] == 1)
        ds_queue_enqueue(_floodfill_queue, [_x - 1, _y]);
    
    if (_y < (array_length(_floodcheck[0]) - 1) && _floodcheck[_x][_y + 1] == 1)
        ds_queue_enqueue(_floodfill_queue, [_x, _y + 1]);
    
    if (_y > 0 && _floodcheck[_x][_y - 1] == 1)
        ds_queue_enqueue(_floodfill_queue, [_x, _y - 1]);
}

ds_queue_destroy(_floodfill_queue);
var _confirm_connection = false;

for (var _x = 0; _x < array_length(_floodcheck); _x++)
{
    if (array_contains(_floodcheck[_x], 1))
    {
        _confirm_connection = true;
        break;
    }
}

if (_confirm_connection)
{
    var _x = -1;
    var _y = -1;
    
    for (var i = 1; i < array_length(_roomlist); i++)
    {
        var _r1 = _roomlist[i];
        var _r2 = _roomlist[i - 1];
        var _from = [_r1.x + ceil(_r1.w / 2), _r1.y + ceil(_r1.h / 2)];
        var _to = [_r2.x + ceil(_r2.w / 2), _r2.y + ceil(_r2.h / 2)];
        ds_grid_set_region(MAP, _from[0], _from[1], _to[0], _from[1], i);
        ds_grid_set_region(MAP, _to[0], _from[1], _to[0], _to[1], i - 1);
    }
}

for (var _x = 2; _x < (MAP_WIDTH - 2); _x++)
{
    for (var _y = 2; _y < (MAP_HEIGHT - 1); _y++)
    {
        if (ds_grid_get_max(MAP, _x - 1, _y - 1, _x + 1, _y + 1) == TILE_WALL && ds_grid_get_min(MAP, _x - 1, _y - 1, _x + 1, _y + 1) >= TILE_WALL && (ds_grid_get_max(MAP, _x - 2, _y - 1, _x + 2, _y + 1) >= TILE_FLOOR || ds_grid_get_max(MAP, _x - 1, _y - 2, _x + 1, _y + 2) >= TILE_FLOOR))
        {
            ds_grid_set_region(MAP, _x - 1, _y - 1, _x + 1, _y + 1, TILE_CAGE_BARS);
            _cage = true;
            ds_grid_set(MAP, _x, _y, TILE_FLOOR);
            _cagepos[0] = _x;
            _cagepos[1] = _y;
        }
        
        if (_cage)
            break;
    }
    
    if (_cage)
        break;
}

if (_cage)
{
    for (var _x = 0; _x < MAP_WIDTH; _x++)
    {
        for (var _y = 0; _y < MAP_HEIGHT; _y++)
        {
            if (_y == 0 || _y == (MAP_HEIGHT - 1) || _x == 0 || _x == (MAP_WIDTH - 1))
                ds_grid_set(MAP, _x, _y, TILE_WALL);
            
            if (ds_grid_get(MAP, _x, _y) == TILE_WALL)
            {
                mp_grid_add_cell(astar, _x, _y);
                
                if (ds_grid_get_max(MAP, clamp(_x - 1, 0, MAP_WIDTH - 1), clamp(_y - 1, 0, MAP_HEIGHT - 1), clamp(_x + 1, 0, MAP_WIDTH - 1), clamp(_y + 1, 0, MAP_HEIGHT - 1)) == TILE_WALL)
                    ds_grid_set(MAP, _x, _y, TILE_WALL_BLANK);
            }
        }
    }
    
    var _pMaxDistToCage = 0;
    var _pMaxDistPos;
    _pMaxDistPos[0] = -1;
    _pMaxDistPos[1] = -1;
    var _pMaxDistToStart = 0;
    var _pStartPos;
    _pStartPos[0] = -1;
    _pStartPos[1] = -1;
    
    for (var i = 0; i < array_length(_roomlist); i++)
    {
        if (!is_undefined(_roomlist[i]) && _roomlist[i])
        {
            var _r = _roomlist[i];
            var _path = path_add();
            
            if (mp_grid_path(astar, _path, struct_get_from_hash(_r, variable_get_hash("x")) + floor(struct_get_from_hash(_r, variable_get_hash("w")) * 0.5), struct_get_from_hash(_r, variable_get_hash("y")) + floor(struct_get_from_hash(_r, variable_get_hash("h")) * 0.5), _cagepos[0], _cagepos[1], false))
            {
                var _pl = path_get_length(_path);
                
                if (_pl > _pMaxDistToCage)
                {
                    _pMaxDistToCage = _pl;
                    _pMaxDistPos[0] = struct_get_from_hash(_r, variable_get_hash("x")) + floor(struct_get_from_hash(_r, variable_get_hash("w")) * 0.5);
                    _pMaxDistPos[1] = struct_get_from_hash(_r, variable_get_hash("y")) + floor(struct_get_from_hash(_r, variable_get_hash("h")) * 0.5);
                }
            }
            
            path_delete(_path);
        }
    }
    
    for (var i = 0; i < array_length(_roomlist); i++)
    {
        if (!is_undefined(_roomlist[i]) && _roomlist[i])
        {
            var _r = _roomlist[i];
            var _path = path_add();
            
            if (mp_grid_path(astar, _path, struct_get_from_hash(_r, variable_get_hash("x")) + floor(struct_get_from_hash(_r, variable_get_hash("w")) * 0.5), struct_get_from_hash(_r, variable_get_hash("y")) + floor(struct_get_from_hash(_r, variable_get_hash("h")) * 0.5), _pMaxDistPos[0], _pMaxDistPos[1], false))
            {
                var _pl = path_get_length(_path);
                
                if (_pl > _pMaxDistToStart)
                {
                    _pMaxDistToStart = _pl;
                    _pStartPos[0] = struct_get_from_hash(_r, variable_get_hash("x")) + floor(struct_get_from_hash(_r, variable_get_hash("w")) * 0.5);
                    _pStartPos[1] = struct_get_from_hash(_r, variable_get_hash("y")) + floor(struct_get_from_hash(_r, variable_get_hash("h")) * 0.5);
                }
            }
            
            path_delete(_path);
        }
    }
    
    with (instance_create(_cagepos[0], _cagepos[1], o45_rescueEntity))
    {
        type = UnknownEnum.Value_0;
        image_index = _GEN.to_rescue;
    }
    
    ds_grid_set(MAP, @@array_get@@(_pMaxDistPos, 0), @@array_get@@(_pMaxDistPos, 1), 25);
    
    with (instance_create(_pMaxDistPos[0], _pMaxDistPos[1], o45_rescueEntity))
    {
        type = UnknownEnum.Value_1;
        image_index = _GEN.SPRITE_RESCUE_CARD;
    }
    
    ds_grid_set(MAP, @@array_get@@(_pStartPos, 0), @@array_get@@(_pStartPos, 1), 26);
    
    with (instance_create(_pStartPos[0], _pStartPos[1], o45_rescueEntity))
    {
        type = UnknownEnum.Value_2;
        intro = 120;
        subtype = o45__Game.charSelected;
        
        switch (subtype)
        {
            case 0:
                subtype = "octavio";
                image_index = _GEN.SPRITE_RESCUE_OCTAVIO;
                hpMax = 8;
                hp = hpMax;
                damage_retaliate = 8;
                break;
            
            case 1:
                subtype = "engle";
                image_index = _GEN.SPRITE_RESCUE_ENGLE;
                hpMax = 4;
                hp = hpMax;
                damage_retaliate = 3;
                break;
            
            case 2:
                subtype = "guin";
                image_index = _GEN.SPRITE_RESCUE_GUIN;
                hpMax = 2;
                hp = hpMax;
                damage_retaliate = 2;
                break;
            
            case 3:
                subtype = "huxley";
                image_index = _GEN.SPRITE_RESCUE_HUXLEY;
                hpMax = 4;
                hp = hpMax;
                damage_retaliate = 2;
                break;
        }
        
        image_index_default = image_index;
    }
    
    var _foe_spawn_index = 0;
    var _foe_spawn_numb = clamp((15 + (o45__Game.deaths - 2)) / ((o45__Game.charSelected == "guin") ? 2 : 1), 5, 25);
    var _foe_spawn_poslist = ds_list_create();
    
    for (var _x = 1; _x < (MAP_WIDTH - 1); _x++)
    {
        for (var _y = 1; _y < (MAP_HEIGHT - 1); _y++)
        {
            var _c = false;
            
            with (o45_rescueEntity)
            {
                if (x == _x && y == _y)
                {
                    _c = true;
                    break;
                }
            }
            
            if (_c)
                continue;
            
            if (ds_grid_get(MAP, _x, _y) > TILE_WALL && abs(_x - _pStartPos[0]) > 2 && abs(_y - _pStartPos[1]) > 2)
                ds_list_add(_foe_spawn_poslist, [_x, _y]);
        }
    }
    
    var _foe_spawn_potential = ds_queue_create();
    scrShuffle(_foe_spawn_poslist);
    var _foe_index = 0;
    
    repeat (ds_list_size(_foe_spawn_poslist))
    {
        ds_queue_enqueue(_foe_spawn_potential, ds_list_find_value(_foe_spawn_poslist, _foe_index));
        _foe_index++;
    }
    
    while (ds_queue_size(_foe_spawn_potential) > 0 && instance_number(o45_rescueEntity) < _foe_spawn_numb)
    {
        var _pos = ds_queue_dequeue(_foe_spawn_potential);
        var _x = _pos[0];
        var _y = _pos[1];
        
        with (instance_create(_x, _y, o45_rescueEntity))
        {
            switch (ds_list_find_value(_GEN.spawn_list, _foe_spawn_index))
            {
                case UnknownEnum.Value_3:
                    type = UnknownEnum.Value_3;
                    image_index = _GEN.SPRITE_RESCUE_GRUNT;
                    spotted_player = false;
                    damage_retaliate = 1;
                    
                    if (scrChoose(0, 1))
                    {
                        if (scrChoose(0, 1))
                            up = true;
                        else
                            down = true;
                    }
                    else if (scrChoose(0, 1))
                    {
                        left = true;
                    }
                    else
                    {
                        right = true;
                    }
                    
                    break;
                
                case UnknownEnum.Value_4:
                    type = UnknownEnum.Value_4;
                    image_index = _GEN.SPRITE_RESCUE_GRUNT_SHOOT;
                    spotted_player = false;
                    damage_retaliate = 1;
                    
                    if (scrChoose(0, 1))
                    {
                        if (scrChoose(0, 1))
                            up = true;
                        else
                            down = true;
                    }
                    else if (scrChoose(0, 1))
                    {
                        left = true;
                    }
                    else
                    {
                        right = true;
                    }
                    
                    break;
                
                case UnknownEnum.Value_7:
                    type = UnknownEnum.Value_7;
                    image_index = _GEN.SPRITE_RESCUE_GRENADIER;
                    spotted_player = false;
                    damage_retaliate = 0;
                    throw_time = scrChoose(1, 2, 3, 4);
                    break;
                
                case UnknownEnum.Value_5:
                    type = UnknownEnum.Value_5;
                    image_index = _GEN.SPRITE_RESCUE_SNIPER;
                    spotted_player = false;
                    damage_retaliate = 0;
                    break;
                
                case UnknownEnum.Value_6:
                    type = UnknownEnum.Value_6;
                    image_index = _GEN.SPRITE_RESCUE_SNIPER_HIDE;
                    spotted_player = false;
                    damage_retaliate = 0;
                    break;
                
                case UnknownEnum.Value_9:
                    type = UnknownEnum.Value_9;
                    image_index = _GEN.SPRITE_RESCUE_JETPACKER;
                    spotted_player = false;
                    damage_retaliate = 0;
                    break;
                
                case UnknownEnum.Value_10:
                    type = UnknownEnum.Value_10;
                    image_index = _GEN.SPRITE_RESCUE_MINIGUNNER;
                    spotted_player = false;
                    damage_retaliate = 1;
                    hp = 4;
                    break;
            }
            
            hprev = hp;
            image_index_default = image_index;
            _foe_spawn_index = (_foe_spawn_index + 1) % ds_list_size(_GEN.spawn_list);
        }
    }
    
    ds_queue_destroy(_foe_spawn_potential);
}

mp_grid_destroy(astar);

if (!_cage)
    event_user(0);

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3,
    Value_4,
    Value_5,
    Value_6,
    Value_7,
    Value_9 = 9,
    Value_10
}
