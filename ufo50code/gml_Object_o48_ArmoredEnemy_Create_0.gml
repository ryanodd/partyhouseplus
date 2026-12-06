if (!verify(o48_Game))
{
    instance_destroy();
    exit;
}

event_inherited();
hp = 5;
moveSpeed = 0.8;
damage = 3;
behavior = o48_Game.BEHAVIOR_STAND;
heavy = true;
resource = -1;
temporary = false;
invincible = true;
