active = true;
var n = scrChoose(1, 2, 2, 3, 3);

repeat (n)
{
    var _x = x + 8 + scrIRandomRange(-16, 16);
    var _y = y + 8 + scrIRandomRange(-16, 16);
    spawned[spawnCount] = instance_create(_x, _y, o32_Dude);
    spawnCount++;
}
