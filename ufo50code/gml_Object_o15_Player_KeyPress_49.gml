exit;

if (o15_Game.level == 1)
    o15_Game.key1 = true;
else if (o15_Game.level == 2)
    o15_Game.key2 = true;

instance_create(x - 32, (y - 64) + 8, o15_EndDoor);
event_user(2);
