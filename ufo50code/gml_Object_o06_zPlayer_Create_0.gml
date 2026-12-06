depth = 500;
sprite_index = s06_Shadow;
state = UnknownEnum.Value_0;
miscCount = 2;
flagSkipCount = 30;
lowSpeedCount = 0;
moveDuration = 0;

if (o06__Game.golfX > -1)
{
    x = o06__Game.golfX;
    y = o06__Game.golfY;
    
    if (room == rm06_Golfania2)
    {
        with (o06_Hole)
            active = false;
    }
    else if (room == rm06_Golfania)
    {
        with (o06_HoleUp)
            active = false;
    }
}

prevX = x;
prevY = y;
x_grid_previous = 0;
y_grid_previous = 0;
launching = false;
launchX = x;
launchY = y;
launchHeight = 0;
z = 0;
zVel = 0;
ballSpeed = 0;
ballSpeedVert = 0;
ballSpeedHorz = 0;
ballDir = 0;
highBounce = false;
buster = o06__Game.golfBuster;
busterCount = 0;
sandWalk = o06__Game.golfSandRoll;
waterWalk = o06__Game.golfWaterRoll;
brakeCount = 0;
brakeCountMax = 40;
sandJumped = false;
aimDir = 0;
aimDirLast = 0;
aimAcc = 1;
aimVel = 0;
aimVelMax = 16;
numCycles = 0;
powCycle = 0;
powCycleSpeed = 4;
powLevel = 0;
powLevelMax = 30;
isMoving = false;
mushroomBounces = 0;
scrollX = 0;
scrollY = 0;
scrollLevel = 0;
scrollXoff = 0;
scrollYoff = 0;
global.g06_freeLook = false;
fricFlat = 0.01;
fric = fricFlat;
fricSand = 0.02;
fricSlope = 0.125;
fricMult = 0.999;
terrainSand = false;
terrainWater = false;
pauseCount = 0;
pauseCountMax = 10;
instance_create(x, y, o06_PlayerBall);
instance_create(x, y, o06_PlayerBallOutline);
instance_create(x, y, o06_AimBall);
instance_create(x, y, o06_AimBallOutline);
instance_create(x, y, o06_ScrollBall);
instance_create(x, y, o06_GroundEffects);
defaultBallSprite = s06_PlayerBall;

if (place_meeting(x, y, o06_WallCrack))
{
    visible = false;
    o06_AimBall.visible = false;
    o06_PlayerBall.visible = false;
}

if (place_meeting(x, y, o06_Hole))
{
    visible = false;
    o06_PlayerBall.sprite_index = s06_PlayerBall_InHole;
}

global.g06_direction_limit = 45;

with (instance_create(x, y, oCamera))
{
    is_lerping = true;
    lerp_to_x = x;
    lerp_to_y = y;
    lerp_type = 3;
    lerp_speed = 0.2;
    object_to_follow = o06_ScrollBall;
}

scr06_MoveToHeightLevel(0);
scrInputClear();
bgmTrig = 0;
tBushSfx = 0;
trigSandBrakeSfx = false;
trigSpecialBrakeSfx = false;

enum UnknownEnum
{
    Value_0
}
