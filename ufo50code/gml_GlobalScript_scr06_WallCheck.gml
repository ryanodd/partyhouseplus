function scr06_WallCheck(arg0)
{
    var _ball = id;
    var _wallcollide = arg0;
    
    if (!instance_exists(_wallcollide))
        return -4;
    
    switch (_wallcollide.object_index)
    {
        case o06_Mushroom:
            scrSfx(sfx_bumper00a, 60);
            _wallcollide.bounceCount = 20;
            _ball.ballSpeed = clamp(_ball.ballSpeed * (1.5 - (_ball.mushroomBounces * 0.05)), 0.8, 8);
            _ball.mushroomBounces++;
            _ball.ballDir = point_direction(_wallcollide.x + 16, _wallcollide.y + 16, _ball.x, _ball.y);
            _ball.x -= _ball.ballSpeedHorz;
            _ball.y -= _ball.ballSpeedVert;
            _wallcollide = -4;
            break;
        
        case o06_WallCrack:
            if (((_ball.ballSpeed > 2 || instance_position(_ball.x, _ball.y, o06_Pit)) && o06__Game.golfBuster) || instance_position(_ball.x, _ball.y, o06_Hole))
            {
                with (o06__Game)
                    scrSfx(soundSpecialBuster[scrIRandom(3)], 60, false, false);
                
                if (instance_position(_ball.x, _ball.y, o06_Hole) && _ball.object_index == o06_zPlayer)
                {
                    with (o06_PlayerBall)
                        visible = true;
                    
                    with (o06_AimBall)
                        visible = true;
                }
                
                instance_destroy(_wallcollide);
                _wallcollide = -4;
            }
            else
            {
                _ball.ballSpeed *= 0.8;
            }
            
            if (_ball.ballSpeed < 0.2)
                _ball.ballSpeed = 0;
            
            break;
        
        case o06_WaterDroplet:
            _wallcollide.bounceCount = 1;
            var _fx = instance_create(_ball.x, _ball.y, o06_SplashEffect);
            _fx.depth = _ball.depth - 10;
            _fx.alarm[1] = 20;
            
            if (_ball.waterWalk)
            {
                scrSfx(sfx_toss02, 60, false, false);
                _ball.ballSpeed *= 0.5;
                instance_destroy(_wallcollide);
                _wallcollide = -4;
            }
            else
            {
                _ball.ballSpeed *= 0.8;
            }
            
            if (_ball.ballSpeed < 0.2)
                _ball.ballSpeed = 0;
            
            break;
        
        case o06_Bush:
        case o06_BushWiggle:
            if (_ball.ballSpeed > 2)
            {
                if (_ball.tBushSfx == 0)
                {
                    scrSfx(sfx_spin00, 55);
                    _ball.tBushSfx = 30;
                }
                
                instance_destroy(_wallcollide);
                _wallcollide = -4;
                _ball.ballSpeed *= 0.99;
            }
            else
            {
                if (_wallcollide.object_index == o06_Bush && _ball.ballSpeed > 0.5)
                {
                    scrSfx(sfx_metal02, 50, false, false);
                    var _replacement_wall = instance_create(_wallcollide.x, _wallcollide.y, o06_BushWiggle);
                    instance_destroy(_wallcollide, false);
                    _wallcollide = _replacement_wall;
                }
                
                _ball.ballSpeed *= 0.8;
                
                if (_ball.ballSpeed < 0.2)
                    _ball.ballSpeed = 0;
            }
            
            break;
        
        case o06_bCyberGopher:
            if (_ball.ballSpeed > 1.5 && _wallcollide.image_index == 1 && _wallcollide.myTurn == 0)
            {
                scrSfx(sfx_bonk06, 60, false, false);
                var _dirFx = scrIRandomRange(0, 11) * 30;
                var _xFx = x + lengthdir_x(8, _dirFx);
                var _yFx = y + lengthdir_y(8, _dirFx);
                var _fx = scrFX(sFX_StarRotate, 0.5, _xFx, _yFx);
                _fx.flickerMode = true;
                _wallcollide.myTurn = 1;
                _wallcollide.flashing = 1;
                _wallcollide.hp--;
                _wallcollide.myPar = clamp(round(_wallcollide.hp / 2) + 5, 5, 10);
                _ball.ballSpeed = 1;
                _ball.zVel = 1;
            }
            else if (_ball.ballSpeed > 1)
            {
                scrSfx(sfx_bonk08, 10, false, false);
            }
            
            break;
        
        case o06_Switch:
            if (!_wallcollide.on)
            {
                scrSfx(sfx_elec02, 60, false, false);
                
                with (o06_SwitchBarrier)
                    changing = true;
                
                _wallcollide.on = true;
                _wallcollide.image_index = 1;
            }
            
            _ball.ballDir = point_direction(_wallcollide.x + 8, _wallcollide.y + 8, _ball.x, _ball.y);
            _ball.ballSpeed = 0.5;
            _ball.zVel = 2;
            _wallcollide = -4;
            break;
        
        case o06__Wall:
        case o06_WallLow:
        case o06_WallHigh:
        case o06_WallShort:
            if (_ball.ballSpeed > 2.5)
            {
                with (o06__Game)
                    scrSfx(soundBonkWallHard[scrIRandom(2)], 50);
                
                var _dirFx = scrIRandomRange(0, 11) * 30;
                var _xFx = x + lengthdir_x(8, _dirFx);
                var _yFx = y + lengthdir_y(8, _dirFx);
                var _fx = scrFX(sFX_StarRotate, 0.5, _xFx, _yFx);
                _fx.flickerMode = true;
            }
            else if (_ball.ballSpeed > 1)
            {
                scrSfx(sfx_bonk08, 10, false, false);
            }
            else if (place_meeting(x, y, o06__Slope))
            {
                _ball.ballSpeed *= 0.8;
            }
            
            break;
    }
    
    with (_ball)
        scr06_SetMovement(UnknownEnum.Value_1, ballSpeed, ballDir, false);
    
    if (instance_exists(_wallcollide))
    {
        if (_wallcollide.object_index == o06_WallLow && z > 0 && !place_meeting(x, y, o06_Bridge))
            _wallcollide = -4;
    }
    
    return _wallcollide;
}

enum UnknownEnum
{
    Value_1 = 1
}
