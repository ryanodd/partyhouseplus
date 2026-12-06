for (var i = 0; i < 3; i++)
{
    var obj = instance_create(x + 8, y + 8, o06_RockChunk);
    obj.direction = rand(1, 360);
    obj.speed = rand(1, 10) / 10;
}

if (!place_meeting(x, y, o06_Hole))
    instance_create(x, y, o06_WallBroken);
