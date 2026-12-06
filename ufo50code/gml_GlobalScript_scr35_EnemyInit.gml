function scr35_EnemyInit()
{
    image_speed = 0.1;
    currSpeed = 1;
    moveCount = 20;
    img = 0;
    attackCountMax = 100;
    attackCount = 0;
    attackDelay = 0;
    attackPow = 20;
    attackStam = 16;
    attackTypes = 0;
    attackCurr = 0;
    hurtCount = 0;
    blockCount = 0;
    canBlock = false;
    canDodge = false;
    dodgeDir = 0;
    canCounter = false;
    canJumpBack = false;
    jumpInTime = 0;
    defense = 0;
    armored = false;
    stunCount = 0;
    stunCountLong = 200;
    stunCountShort = 60;
    idleTime = 60;
    timeToReact = false;
    inForeground = true;
    isFlying = false;
    flyType = 0;
    flyHeight = 64;
    z = 0;
    ySpeed = 0;
    xSpeed = 0;
    mySpritePrev = sprite_index;
    mySpriteWidth = sprite_get_width(sprite_index);
    mySpriteHeight = sprite_get_height(sprite_index);
    animCount = 0;
    animState = 0;
    deathTime = 80;
    state = UnknownEnum.Value_m1;
}

enum UnknownEnum
{
    Value_m1 = -1
}
