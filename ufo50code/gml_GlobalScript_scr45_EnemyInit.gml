function scr45_EnemyInit()
{
    type = 0;
    hp = 2;
    damage = 1;
    walkSpeed = 2;
    worth = 10;
    origState = 0;
    state = 0;
    origX = x;
    origY = y;
    image_speed = 0.2;
    faceLeft = false;
    dynamicDepth = true;
    direction = 0;
    invincibility = 0;
    blink = 0;
    blinkToggle = false;
    moveCount = 0;
    moveCount2 = 0;
    miscCount = 0;
    runDist = 384;
    z = 0;
    zVel = 0;
    grav = 0.1;
    shotsFired = 0;
    sfxTrig = false;
}
