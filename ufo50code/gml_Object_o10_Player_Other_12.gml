var _drop = -4;
var _item_dropped = o10_Game.carry[toDrop];
var itemType = o10_Egg;

switch (_item_dropped.item_type)
{
    case UnknownEnum.Value_1:
        itemType = o10__FuelTank;
        break;
    
    case UnknownEnum.Value_2:
        itemType = o10__TorpBoost;
        break;
    
    case UnknownEnum.Value_3:
        itemType = o10__MissileSys;
        break;
    
    case UnknownEnum.Value_4:
        itemType = o10__RadarSys;
        break;
    
    case UnknownEnum.Value_7:
        itemType = o10__FuelSys;
        break;
    
    case UnknownEnum.Value_8:
        itemType = o10__Armor;
        break;
    
    case UnknownEnum.Value_5:
        itemType = o10__BusterSys;
        break;
    
    case UnknownEnum.Value_11:
        itemType = o10__DrillSys;
        break;
    
    case UnknownEnum.Value_6:
        itemType = o10__ChargeSys;
        break;
    
    case UnknownEnum.Value_10:
        itemType = o10__LightSys;
        break;
    
    case UnknownEnum.Value_12:
        itemType = o10__HomingSys;
        break;
    
    case UnknownEnum.Value_9:
        itemType = o10__PowerDash;
        break;
    
    case UnknownEnum.Value_14:
        itemType = o10_Egg;
        break;
    
    case UnknownEnum.Value_13:
        itemType = o10_DepthCharge;
        break;
}

if (array_length(o10_Game.carry) > 1)
{
    var i = array_length(o10_Game.carry) - 1;
    
    while (i > toDrop)
    {
        var _item = o10_Game.carry[i];
        _item.x = o10_Game.carry[i - 1].x;
        _item.y = o10_Game.carry[i - 1].y;
        i--;
    }
}

if (dropCount > 30 && toDrop == 0)
{
    _item_dropped.x = x;
    _item_dropped.y = y;
}

lastDropped = instance_create(_item_dropped.x - 8, _item_dropped.y - 8, itemType);

with (lastDropped)
{
    itemID = _item_dropped.item_id;
    orbit_x = x;
    orbit_y = y;
    orbit_dist = 0;
    collected = 0;
    visible = true;
    dropped = 80;
    canMove = true;
    depth = other.depth - 1;
    collectedNum = 0;
}

if (_item_dropped.item_id != -1)
    o10_Game.itemsCollected[_item_dropped.item_id] = 3;

array_delete(o10_Game.carry, toDrop, 1);

enum UnknownEnum
{
    Value_1 = 1,
    Value_2,
    Value_3,
    Value_4,
    Value_5,
    Value_6,
    Value_7,
    Value_8,
    Value_9,
    Value_10,
    Value_11,
    Value_12,
    Value_13,
    Value_14
}
