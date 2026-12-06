if (fire2pressed && dunkReady)
{
    with (o23_Mas)
        scrSfx(soundDunk, 50);
    
    dunkReady = false;
    dunkActive = true;
    flamingBallReady = true;
    var fx = scrFX(s23_FxShot, 0.5, x, y);
    fx.depth = depth - 1;
    tTrail = 20;
    
    for (var i = 0; i < 5; i++)
    {
        xTrail[i] = x;
        yTrail[i] = y;
    }
    
    scr23_calc(SET_YSPEED, max(4, ysp + 4));
    scrFFrame(10);
}

if (gravDly == 0)
    scr23_calc(SET_YSPEED, ysp + 0.1);

if (xsp < 0)
    xx = min(xx, x);
else
    xx = max(xx, x);

if (ysp < 0)
    yy = min(yy, y);
else
    yy = max(yy, y);

var _xCollision = x;
var _yCollision = y;
var _xPrev = -1;
var _yPrev = -1;
var _n = 0;
var _collisionAhead = false;
var bumper = -4;
var diagWall = -4;
var flatWall = -4;

while (_n < 1)
{
    if (xsp == 0 && ysp == 0)
        break;
    
    while (_xCollision == _xPrev && _yCollision == _yPrev)
    {
        _n += 0.25;
        _n = min(_n, 1);
        _xCollision = xx + (xsp * _n);
        _yCollision = yy + (ysp * _n);
        
        if (xsp < 0)
            _xCollision = ceil(_xCollision);
        else
            _xCollision = floor(_xCollision);
        
        if (ysp < 0)
            _yCollision = ceil(_yCollision);
        else
            _yCollision = floor(_yCollision);
        
        if (_n == 1)
            break;
    }
    
    _xPrev = _xCollision;
    _yPrev = _yCollision;
    bumper = instance_place(_xCollision, _yCollision, oEnemy);
    diagWall = instance_place(_xCollision, _yCollision, oBlockDPar);
    flatWall = instance_place(_xCollision, _yCollision, oBlockSq);
    
    if (verify(bumper))
    {
        if (bumper.destroyed[num])
            bumper = -4;
    }
    
    if (verify(diagWall))
    {
        var _invalidate = false;
        
        switch (diagWall.object_index)
        {
            case o23_BD1:
                if (!((direction >= 0 && direction < 45) || (direction > 225 && direction < 360)))
                    _invalidate = true;
                
                break;
            
            case o23_BD2:
                if (!(direction > 135 && direction < 315))
                    _invalidate = true;
                
                break;
            
            case o23_BD3:
                if (!(direction > 45 && direction < 225))
                    _invalidate = true;
                
                break;
            
            case o23_BD4:
                if (!((direction >= 0 && direction < 135) || (direction > 315 && direction < 360)))
                    _invalidate = true;
                
                break;
        }
        
        if (_invalidate)
            diagWall = -4;
    }
    
    if (verify(bumper) || verify(diagWall) || verify(flatWall))
    {
        xCollision = _xCollision;
        yCollision = _yCollision;
        break;
    }
}

if (verify(bumper))
{
    diagWall = -4;
    flatWall = -4;
    flamingBallReady = false;
    var _otherIndex = bumper.object_index;
    var _otherParent = object_get_parent(_otherIndex);
    
    if (_otherParent == o23__enemyA)
    {
        bumper.hit = true;
        
        switch (_otherIndex)
        {
            case o23_Trampoline:
                with (o23_Mas)
                    scrSfx(soundTrampolineBounce, 40, false, false);
                
                scr23_SetDM(DM_BOUNCE);
                tTrail = 6;
                
                for (var i = 0; i < 5; i++)
                {
                    xTrail[i] = x;
                    yTrail[i] = y;
                }
                
                y = bumper.y + 4;
                
                if (abs(xsp) > 2)
                    scr23_calc(SET_XSPEED, xsp * 0.75);
                else if (abs(xsp) < 1)
                    scr23_calc(SET_XSPEED, xsp * 2);
                
                scr23_calc(SET_DIRECTION, direction + scrChoose(-1, 1));
                scr23_calc(SET_YSPEED, -4);
                allowFreeMovement = false;
                break;
            
            case o23_Water:
                var splashfx = s23_Splash;
                var splashfx2 = s23_SplashShort;
                
                if (room == rm23_Pingolf02)
                {
                    splashfx = s23_SplashB;
                    splashfx2 = s23_SplashBShort;
                }
                
                var _angle1 = abs(angle_difference(direction, 0));
                var _angle2 = abs(angle_difference(direction, 180));
                var _atSkipAngle = _angle1 < 40 || _angle2 < 40;
                
                if (sp > 2 && _atSkipAngle)
                {
                    with (o23_Mas)
                        scrSfx(soundWaterSkip, 50, false, false);
                    
                    scr23_SetDM(DM_SKIP);
                    y = bumper.y - 4;
                    scr23_calc(SET_YSPEED, -ysp);
                    scr23_calc(SET_SPEED, sp * 0.8);
                    var _fx = scrFX(splashfx, 1/3, x - 8, bumper.y - 32);
                    _fx.depth = 10;
                    allowFreeMovement = false;
                }
                else if (!inWater)
                {
                    with (o23_Mas)
                        scrSfx(soundWaterSplash, 50);
                    
                    scr23_SetDM(DM_DROWN);
                    inWater = true;
                    xsp = 0;
                    var _fx = scrFX(splashfx, 1/3, x - 8, bumper.y - 32);
                    _fx.depth = 10;
                    _fx = scrFX(splashfx2, 1/3, x - 16, bumper.y - 24);
                    _fx.depth = 10;
                    _fx = scrFX(splashfx2, 1/3, x, bumper.y - 24);
                    _fx.depth = 10;
                }
                
                break;
            
            default:
                if (_otherIndex == o23_BumperSmall)
                {
                    with (o23_Mas)
                        scrSfx(soundBumperSmall, 50);
                }
                else if (_otherIndex == o23_Bumper)
                {
                    with (o23_Mas)
                        scrSfx(soundBumperBig, 50);
                }
                
                scr23_SetDM(DM_BUMPER);
                var _bumpDir = point_direction(x, y, bumper.x + bumper.offset, bumper.y + bumper.offset);
                var _dir = (direction + 180) - angle_difference(direction, _bumpDir);
                _dir += scrIRandomRange(-5, 5);
                scr23_calc(SET_DIRECTION, _dir);
                scr23_calc(SET_SPEED, 3);
                break;
        }
    }
    else if (_otherParent == o23__enemyB)
    {
        with (o23_Mas)
            scrSfx(soundEnemyDestroy, 60, false, false);
        
        bumper.destroyed[num] = true;
        
        with (bumper)
        {
            var _dir = scrIRandom(11) * 30;
            
            for (var i = 0; i < 3; i++)
            {
                var _dirFx = _dir + (120 * i);
                var _x = round(x + offset + lengthdir_x(6, _dirFx));
                var _y = round(y + offset + lengthdir_y(6, _dirFx));
                var _fx = scrFX(s23_SandExplosion, 1/3, _x, _y);
                _fx.direction = _dirFx;
                _fx.speed = 2/3;
            }
            
            visible = false;
        }
        
        scr23_calc(SET_SPEED, sp * 0.4);
    }
}

if ((verify(flatWall) || verify(diagWall)) && ysp > 0 && goalDist <= 32)
    closeShot = true;

if (verify(diagWall) && verify(flatWall))
{
    event_user(EVENT_TO_WALL_NORMAL);
    var _xspSign = sign(xsp);
    var _yspSign = sign(ysp);
    
    if (!place_meeting(xToWall + _xspSign, yToWall + _yspSign, oBlockSq))
        flatWall = -4;
    else
        diagWall = -4;
}

if (verify(diagWall))
{
    event_user(EVENT_TO_WALL_DIAGONAL);
    x = xToWall;
    y = yToWall;
    xx = xToWall;
    yy = yToWall;
    var _wallOutDirection = 45;
    var _groundLevelWall = false;
    var _glueRotation = 1;
    var _glueSetDirection0 = 45;
    var _glueSetDirection1 = 225;
    var _oDir = 45;
    var _glued = false;
    
    switch (diagWall.object_index)
    {
        case o23_BD1:
            _glueRotation = 1;
            _wallOutDirection = 135;
            _groundLevelWall = true;
            break;
        
        case o23_BD2:
            _glueRotation = -1;
            _wallOutDirection = 45;
            _groundLevelWall = true;
            break;
        
        case o23_BD3:
            _glueRotation = 1;
            _wallOutDirection = 315;
            _groundLevelWall = false;
            break;
        
        case o23_BD4:
            _glueRotation = -1;
            _wallOutDirection = 225;
            _groundLevelWall = false;
            break;
    }
    
    if (_glueRotation == 1)
    {
        _glueSetDirection0 = 45;
        _glueSetDirection1 = 225;
    }
    else
    {
        _glueSetDirection0 = 135;
        _glueSetDirection1 = 315;
    }
    
    var _angleDelta0 = abs(angle_difference(direction, _glueSetDirection0));
    var _angleDelta1 = abs(angle_difference(direction, _glueSetDirection1));
    
    if (_angleDelta0 < _angleDelta1)
        _oDir = _glueSetDirection0;
    else
        _oDir = _glueSetDirection1;
    
    if (_groundLevelWall && (abs(angle_difference(direction, _glueSetDirection0)) <= 25 || abs(angle_difference(direction, _glueSetDirection1)) <= 25))
        _glued = true;
    
    if (!_glued)
    {
        var _angRel = abs(angle_difference(direction, _wallOutDirection + 180));
        var _skew = min(0.01 + (_angRel * 0.02), 1) * min(sp / 4, 1.5);
        _skew = min(_skew + 0.2, 0.9);
        var _twist = 45 * _glueRotation;
        scr23_calc(SET_DIRECTION, direction + _twist);
        scr23_calc(SET_XSPEED, -xsp);
        scr23_calc(SET_DIRECTION, direction - _twist);
        var _aDir = angle_difference(direction, _oDir);
        scr23_calc(SET_DIRECTION, direction - (_aDir * _skew));
    }
    
    if (_groundLevelWall && (abs(angle_difference(direction, _glueSetDirection0)) <= 25 || abs(angle_difference(direction, _glueSetDirection1)) <= 25))
        _glued = true;
    
    if (_glued)
    {
        if (xsp > 0)
        {
            if (_glueRotation == 1)
                scr23_calc(SET_DIRECTION, 45);
            else
                scr23_calc(SET_DIRECTION, 315);
        }
        else if (_glueRotation == 1)
        {
            scr23_calc(SET_DIRECTION, 225);
        }
        else
        {
            scr23_calc(SET_DIRECTION, 135);
        }
        
        if (flamingBallReady && flamingBallTimer == -1)
        {
            with (o23_Mas)
                scrSfx(soundSlideFire, 60);
            
            scr23_SetDM(DM_FLAMING);
            flamingBallReady = false;
            flamingBallTimer = floor(sp) * 10;
        }
        else if (sp > 4)
        {
            with (o23_Mas)
                scrSfx(soundSlideNormal, 50);
        }
        
        if (sp > 3)
            allowFreeMovement = false;
        
        state = STATE_ROLLING;
    }
    else
    {
        if (sp > 4)
        {
            var _x = scrQuantize(x, 8);
            var _y = scrQuantize(y, 8);
            var bfx = scrFX(s23_FxBonk45, 1/3, _x, _y);
            bfx.image_angle = _wallOutDirection - 45;
            bfx.depth = depth - 1;
            bfx.flickerMode = true;
        }
        
        scr23_hitSfx(sp);
        scr23_calc(SET_SPEED, sp * 0.7);
        allowFreeMovement = false;
    }
}
else if (verify(flatWall))
{
    event_user(EVENT_TO_WALL_NORMAL);
    x = xToWall;
    y = yToWall;
    var _xspSign = sign(xsp);
    var _yspSign = sign(ysp);
    var _collisionHorizontal = place_meeting(x + _xspSign, y, oBlockSq);
    var _collisionVertical = place_meeting(x, y + _yspSign, oBlockSq);
    
    if (!(_collisionHorizontal || _collisionVertical))
    {
        _collisionVertical = true;
        _collisionHorizontal = true;
    }
    
    if (_collisionHorizontal)
    {
        xx = x;
        
        if (abs(xsp) > 4 && y <= (camera_get_view_y(view_get_camera(0)) + 152))
        {
            var _x = x - (4 * _xspSign);
            var _y = scrQuantize(y - 8, 16) + 8;
            var bfx = scrFX(s23_FxBonk00, 1/3, _x, _y);
            bfx.image_angle = scrWrap(90 + (90 * _xspSign), 360);
            bfx.depth = depth - 1;
            bfx.flickerMode = true;
        }
        
        scr23_hitSfx(xsp);
        scr23_calc(SET_XSPEED, -(xsp * 0.8));
        allowFreeMovement = false;
    }
    
    if (_collisionVertical)
    {
        yy = y;
        flamingBallReady = false;
        
        if (ysp > 0 && ysp < 0.7)
        {
            scr23_calc(SET_YSPEED, 0);
            state = STATE_ROLLING;
        }
        else
        {
            var _terrainHit = false;
            var _fricBounce = 0.6;
            var _sand = instance_place(x, y + 1, o23_Sand);
            var _ice = instance_place(x, y + 1, o23_IceBlock);
            
            if (verify(_sand))
            {
                _terrainHit = true;
                
                if (sp > 2)
                {
                    if (!inHole)
                    {
                        with (o23_Mas)
                            scrSfx(soundHitSand, 50, false, false);
                        
                        scr23_SetDM(DM_SAND, true);
                    }
                    
                    var _fx = scrFX(s23_FxSand, 1/3, x, _sand.y - 8);
                    _fx.depth = depth - 1;
                }
                
                scr23_calc(SET_SPEED, sp * 0.25);
            }
            else if (verify(_ice))
            {
                _terrainHit = true;
                _fricBounce = 0.8;
                
                if (sp > 2)
                {
                    with (o23_Mas)
                        scrSfx(soundHitIce, 50, false, false);
                    
                    instance_create(x, y - 4, o23_IceFx);
                }
            }
            
            if (!_terrainHit)
            {
                if (abs(ysp) > 4 && y <= (camera_get_view_y(view_get_camera(0)) + 152))
                {
                    var _x = scrQuantize(x - 8, 16) + 8;
                    var _y = y - (4 * _yspSign);
                    var bfx = scrFX(s23_FxBonk00, 1/3, _x, _y);
                    bfx.image_angle = scrWrap(180 - (90 * _yspSign), 360);
                    bfx.depth = depth - 1;
                    bfx.flickerMode = true;
                }
            }
            
            if (ysp > 0)
            {
                if (!_terrainHit)
                    scr23_hitSfx(ysp);
                
                scr23_calc(SET_XSPEED, xsp * _fricBounce);
            }
            else
            {
                scr23_hitSfx(ysp);
            }
            
            if (!dunkActive)
                scr23_calc(SET_YSPEED, -(ysp * 0.4));
            else
                scr23_calc(SET_YSPEED, -(ysp * 0.6));
            
            dunkActive = false;
            flamingBallReady = false;
            allowFreeMovement = false;
        }
    }
}

if (allowFreeMovement)
{
    xx += xsp;
    yy += ysp;
    
    if (xsp < 0)
        x = ceil(xx);
    else
        x = floor(xx);
    
    if (ysp < 0)
        y = ceil(yy);
    else
        y = floor(yy);
}
