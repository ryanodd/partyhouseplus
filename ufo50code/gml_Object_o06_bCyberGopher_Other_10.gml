var enemyListPos = [];

for (i = 0; i < (floor(room_width / 16) * 20); i++)
{
    var _xx = i % floor(room_width / 16);
    var _yy = floor(i / floor(room_width / 16));
    
    if (!position_meeting((_xx * 16) + 8, (_yy * 16) + 8, o06__Wall) && !position_meeting((_xx * 16) + 8, (_yy * 16) + 8, o06__Slope) && !position_meeting((_xx * 16) + 8, (_yy * 16) + 8, o06_Pit) && !position_meeting((_xx * 16) + 8, (_yy * 16) + 8, o06_Hole) && !position_meeting((_xx * 16) + 8, (_yy * 16) + 8, o06_Water) && !position_meeting((_xx * 16) + 8, (_yy * 16) + 8, oEnemy) && !position_meeting((_xx * 16) + 8, (_yy * 16) + 8, o06_FragileGround) && !position_meeting((_xx * 16) + 8, (_yy * 16) + 8, o06_FlowerJump) && !position_meeting((_xx * 16) + 8, (_yy * 16) + 8, o06_RoughGrass) && collision_rectangle((_xx * 16) - 16, (_yy * 16) - 16, (_xx * 16) + 32, (_yy * 16) + 32, o06_zPlayer, true, false) == -4)
        array_push(enemyListPos, [_xx * 16, _yy * 16]);
}

scrShuffleArray(enemyListPos);
var _ecount = 0;

with (oEnemy)
{
    if (y <= 320)
        _ecount++;
}

with (o06_FragileGround)
{
    if (y <= 320)
        _ecount += 0.25;
}

var i = 0;
var enemyNumber = min(array_length(enemyListPos), 10 - hp - floor(_ecount / 2));

while (i < enemyNumber)
{
    var _pos = enemyListPos[i];
    
    if ((i % 3) != 0)
    {
        with (instance_create(_pos[0] + 8, _pos[1] + 8, scrChoose(o06_eLadyBug, o06_eRhinoBeetle)))
        {
            isMoving = true;
            zVel = 3;
        }
    }
    else
    {
        instance_create(_pos[0], _pos[1], o06_FragileGround);
    }
    
    for (var n = 0; n < 5; n++)
    {
        var _dir = scrIRandom(360);
        var _fx = instance_create(_pos[0] + 8 + lengthdir_x(scrIRandom(16), _dir), _pos[1] + 8 + lengthdir_y(scrIRandom(16), _dir), o06_RockChunk);
        _fx.speed = scrRandom(4);
        _fx.direction = scrIRandomRange(45, 135);
    }
    
    i += 1;
}
