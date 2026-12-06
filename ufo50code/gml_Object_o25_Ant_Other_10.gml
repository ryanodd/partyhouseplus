if (scrOnScreenEx(0))
    scrSfx(sfx_fight_loop00, 80, true, false);

tx = x - other.x;
ty = y - other.y;
tx = floor(tx / 2);
ty = floor(ty / 2);
var obj = instance_create(x - tx, y - ty, o25_FightCloud);
obj.a1class = other.class;
obj.a1hp = other.hp;
obj.a1x = other.x;
obj.a1y = other.y;
obj.a1food = other.carryFood;
obj.a1player = !other.isCPU;
obj.a1command = other.command;
obj.a1state = other.state;
obj.a1ai = other.ai;
obj.a2class = class;
obj.a2hp = hp;
obj.a2x = x;
obj.a2y = y;
obj.a2food = carryFood;
obj.a2player = !isCPU;
obj.a2command = command;
obj.a2state = state;
obj.a2ai = ai;

with (other)
{
    nullDeath = true;
    instance_destroy();
}

nullDeath = true;
instance_destroy();
