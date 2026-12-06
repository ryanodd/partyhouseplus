event_inherited();
depth = 201;
hpMax = o10_Game.sharkHP_max;
hp = o10_Game.sharkHP;
damage = 1000;
boss = true;
name = scrString("boss_name_shark");
doesBump = false;
doesStun = false;
dying = 0;
state = 0;
moveCountMax = 120;
moveCount = moveCountMax;
pilotCount = 0;
pilotShotsMax = 0;
pilotShots = pilotShotsMax;
shotCountMax = 160;
shotCount = shotCountMax;
onPath = true;
myPath = p10_GreatWhiteLoop2;
myPathCurrPoint = 0;
var _px = path_get_point_x(myPath, myPathCurrPoint);
var _py = path_get_point_y(myPath, myPathCurrPoint);
x = _px;
xstart = x;
y = _py;
ystart = y;
returnX = x;
returnY = y;
dashDir = scrChoose(0, 90, 180, 270);
l = 0;
xVel = 0;
yVel = 0;
shake = 0;
warningRange = 0;
warningTime = 0;
warningTextNear = scrStringSplit("shark_warningTextNear", 30, 2);
warningTextSafe = scrStringSplit("shark_warningTextSafe", 30, 2);
warningTextOnScreen = scrStringSplit("shark_warningTextOnScreen", 30, 2);
warningTextSpotted = scrStringSplit("shark_warningTextSpotted", 30, 2);

for (var i = 0; i < 10; i++)
{
    pilotFriend[i] = -4;
    pilotFriendLaunched[i] = 0;
}

sfxTrig = false;
