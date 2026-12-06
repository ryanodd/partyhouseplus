event_inherited();
depth = 201;
image_speed = 0;
direction = 90;
faceLeft = false;
hpMax = o10_Game.morayHP_max;
hp = o10_Game.morayHP;
boss = true;
name = scrString("boss_name_eel");
xVel = 0;
yVel = 0;
damage = 1000;
shotCountMax = 120;
shotCount = shotCountMax;
moveCountMax = 40;
moveCount = moveCountMax;
doesBump = true;
doesStun = false;
dying = 0;
spinStart = 0;
onPath = true;
myPath = p10_EelLoop1;
myPathCurrPoint = 0;
var _px = path_get_point_x(myPath, myPathCurrPoint);
var _py = path_get_point_y(myPath, myPathCurrPoint);
x = _px;
y = _py;
var prevSeg = instance_create(x, y, o10_eMorayBody);
prevSeg.target = id;

for (var i = 0; i < 8; i++)
{
    bodySegs[i] = prevSeg;
    
    with (instance_create(x, y, o10_eMorayBody))
    {
        if (i == 6 || i == 7)
        {
            sprite_index = s10_MorayTail;
            image_index = i - 5;
        }
        else if (scrIRandom(o10_Game.morayHP_max * 0.6) > o10_Game.morayHP)
        {
            hp = 9;
            sprite_index = s10_MorayBodyHurt;
        }
        
        depth = 202 + i;
        target = prevSeg;
        prevSeg = id;
        segNum = i + 1;
    }
}

warningRange = 0;
warningTime = 0;
warningTextNear = scrStringSplit("moray_warningTextNear", 30, 2);
warningTextSafe = scrStringSplit("moray_warningTextSafe", 30, 2);
warningTextOnScreen = scrStringSplit("moray_warningTextOnScreen", 30, 2);
warningTextSpotted = scrStringSplit("moray_warningTextSpotted", 30, 2);
sfxTrig = false;
