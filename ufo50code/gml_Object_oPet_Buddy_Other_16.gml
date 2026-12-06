SUB_INIT = 0;
SUB_MOVE_TO_BUSHES = 1;
SUB_WATER_LEFT = 2;
SUB_WATER_RIGHT = 3;
SUB_RETURN_CAN = 4;

if (substate == SUB_INIT)
{
    if (itemCooldown[ITEM_WATER_CAN] > 0)
    {
        scrSwitchState(STATE_THINK);
        exit;
    }
    else
    {
        itemCooldown[ITEM_WATER_CAN] = COOLDOWN_TIME;
    }
    
    scrPetSfx(soundItemPickUp);
    carrySprite = sPet_ItemWaterCan;
    item[ITEM_WATER_CAN].active = false;
    scrSwitchSub(SUB_MOVE_TO_BUSHES);
}
else if (substate == SUB_MOVE_TO_BUSHES)
{
    direction = 90;
    speed = WALK_SPEED;
    
    if (y <= 176)
    {
        sfxTrig = false;
        y = 176;
        scrSwitchSub(SUB_WATER_LEFT);
    }
}
else if (substate == SUB_WATER_LEFT)
{
    if (!sfxTrig)
        scrPetSfx(soundInteract[ITEM_WATER_CAN]);
    
    direction = 180;
    speed = WALK_SPEED;
    carrySprite = sPet_ItemWaterCanOn;
    
    if (x <= 200)
    {
        x = 200;
        scrSwitchSub(SUB_WATER_RIGHT);
    }
}
else if (substate == SUB_WATER_RIGHT)
{
    direction = 0;
    speed = WALK_SPEED;
    carrySprite = sPet_ItemWaterCanOn;
    
    if (x >= 264)
    {
        x = 264;
        carrySprite = sPet_ItemWaterCan;
        scrSwitchSub(SUB_RETURN_CAN);
    }
}
else if (substate == SUB_RETURN_CAN)
{
    var _nodeID = nodeID[nodeHere];
    
    if (instance_exists(_nodeID))
    {
        direction = point_direction(x, y, _nodeID.x, _nodeID.y);
        speed = WALK_SPEED;
        
        if (point_distance(x, y, _nodeID.x, _nodeID.y) <= 1)
        {
            x = _nodeID.x;
            y = _nodeID.y;
            item[ITEM_WATER_CAN].active = true;
            carrySprite = -1;
            scrSwitchState(STATE_THINK);
        }
    }
}

sprite_index = sPet_Buddy;
image_speed = 0;
stateCounter++;
var animToggle = floor(stateCounter / 20) % 2;

if (abs(hspeed) > abs(vspeed))
{
    if (hspeed < 0)
        dir = DIR_LEFT;
    else
        dir = DIR_RIGHT;
}
else if (vspeed < 0)
{
    dir = DIR_UP;
}
else
{
    dir = DIR_DOWN;
}

image_index = (dir * 4) + 2 + animToggle;
