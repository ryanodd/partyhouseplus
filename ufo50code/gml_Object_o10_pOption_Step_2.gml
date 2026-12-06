if (instance_exists(o10_Player))
{
    image_xscale = lerp(1, -1, o10_Player.faceLeft);
    
    if (moveCount == 0)
    {
        image_angle = round((o10_Player.drawAngle % 360) / 45) * 45;
        
        if (o10_Player.drawAngle == 0 && o10_Player.faceLeft)
            image_angle = 180;
        
        image_xscale = 1;
    }
    else
    {
        image_angle = moveCount * 45 * image_xscale;
        
        if (optionType == 1)
            followLerp = 0.1;
    }
    
    if (o10_Player.blink > 0)
        followLerp = 0.05;
    else if (o10_Player.dashing)
        followLerp = 0.1;
    else
        followLerp = min(followLerp + 0.05, 1);
    
    circletime += 5;
    
    switch (optionType)
    {
        case 0:
            x = lerp(x, o10_Player.x + lengthdir_x(16 * followLerp, circletimeBase + circletime), followLerp);
            y = lerp(y, o10_Player.y + lengthdir_y(16 * followLerp, circletimeBase + circletime), followLerp);
            break;
        
        case 1:
            var _blocking = -4;
            moveCount = max(moveCount - 1, 0);
            var _id = id;
            var _nearest = 1000;
            var _angle = circletimeBase + circletime;
            
            with (o10__EnemyShot)
            {
                if (point_distance(x, y, oPlayer.x, oPlayer.y) < _nearest)
                {
                    var _cont = false;
                    
                    with (o10_pOption)
                    {
                        if (id != other.id && optionType == 1 && moveCount == 0 && point_distance(x, y, other.x, other.y) < point_distance(_id.x, _id.y, other.x, other.y))
                            _cont = true;
                    }
                    
                    if (_cont)
                    {
                    }
                    else
                    {
                        _nearest = point_distance(x, y, oPlayer.x, oPlayer.y);
                        _angle = point_direction(oPlayer.x, oPlayer.y, x, y);
                    }
                }
            }
            
            if (_nearest > 64)
                _angle = circletimeBase + circletime;
            else if (moveCount == 0)
                followLerp = 0.2;
            else if (moveCount > 0)
                _angle -= 180;
            
            x = lerp(x, o10_Player.x + lengthdir_x(16 * max(followLerp, _nearest <= 64 || moveCount > 0), _angle), followLerp);
            y = lerp(y, o10_Player.y + lengthdir_y(16 * max(followLerp, _nearest <= 64 || moveCount > 0), _angle), followLerp);
            break;
    }
}

act = false;
