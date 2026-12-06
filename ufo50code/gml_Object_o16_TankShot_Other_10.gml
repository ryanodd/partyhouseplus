var parablock = instance_place(xCollision, yCollision, o16_ParasiteBlock);

if (instance_exists(parablock))
{
    if (parablock.state == 0)
    {
        with (parablock)
        {
            life--;
            
            if (life > 0)
            {
                with (o16_Mas)
                    scrSfx(soundEnemyDamage, 30);
                
                dFlash = 6;
            }
            else
            {
                with (o16_Mas)
                    scrSfx(soundParasiteBlock, 50);
                
                image_index = 2;
                state = 1;
                
                with (myLock)
                {
                    var fx = scrFX(s16_FxExpl, 1, x + 8, y + 8);
                    fx.depth = 50;
                    var _capsulePad = instance_place(x, y + 1, o16_CapsulePad);
                    
                    with (_capsulePad)
                        state = STATE_IDLE;
                    
                    instance_destroy();
                }
            }
        }
        
        instance_destroy();
        exit;
    }
}

var bblock = instance_place(xCollision, yCollision, o16_BlastBlock);

if (instance_exists(bblock))
{
    with (o16_Mas)
        scrSfx(soundBlastBlock, 60);
    
    var _xview = camera_get_view_x(view_get_camera(0));
    var _yview = camera_get_view_y(view_get_camera(0));
    
    with (bblock)
    {
        var fx = scrFX(s16_FxExpl, 1, x + 8, y + 8);
        fx.depth = 50;
        instance_destroy();
    }
    
    with (oEnemy)
    {
        if (x >= (_xview + 8) && x <= ((_xview + 384) - 8) && y >= (_yview + 8) && y <= ((_yview + 216) - 8))
            scr16_eDamage(99);
    }
    
    with (o16_WeakBlock)
    {
        if (x >= _xview && x <= ((_xview + 384) - 16) && y >= _yview && y <= ((_yview + 216) - 16))
        {
            var fx = scrFX(s16_FxExpl, 1, x + 8, y + 8);
            fx.depth = 50;
            
            repeat (3)
            {
                var rubble = instance_create(x + scrIRandomRange(4, 12), y + scrIRandomRange(4, 12), o16_Rubble);
                rubble.direction = 90 + scrIRandomRange(-45, 45);
                rubble.speed = scrChoose(1, 1.5, 2);
            }
            
            instance_destroy();
        }
    }
    
    with (o16_Bullet01)
        instance_destroy();
    
    with (o16_Bullet03)
        instance_destroy();
    
    with (o16_Bullet05)
        instance_destroy();
    
    with (o16_Bullet06)
        instance_destroy();
    
    instance_destroy();
    exit;
}

var pblock = instance_place(xCollision, yCollision, o16_PushBlock);

if (instance_exists(pblock))
{
    if (pblock.state == 0)
    {
        var pblockPrevX = pblock.x;
        
        if (direction >= 90 && direction < 270)
        {
            with (pblock)
            {
                if (!place_meeting(x - 16, y, oBlockPar))
                    x -= 16;
                else if (!place_meeting(x + 16, y, oBlockPar))
                    x += 16;
            }
        }
        else
        {
            with (pblock)
            {
                if (!place_meeting(x + 16, y, oBlockPar))
                    x += 16;
                else if (!place_meeting(x - 16, y, oBlockPar))
                    x -= 16;
            }
        }
        
        if (pblock.x != pblockPrevX)
        {
            with (o16_Mas)
                scrSfx(soundPushBlock, 25);
        }
    }
    
    instance_destroy();
    exit;
}

var brain = instance_place(xCollision, yCollision, o16_Brain);

if (instance_exists(brain))
{
    with (brain)
    {
        if (instance_exists(dad))
        {
            dad.dead[num] = true;
            
            with (dad)
            {
                flash = 24;
                var open = true;
                
                for (var i = 0; i < 4; i++)
                {
                    if (!dead[i])
                        open = false;
                }
                
                if (open)
                {
                    with (o16_Mas)
                        scrSfx(soundBrainDoorOpen, 50);
                    
                    flash = 0;
                    image_index++;
                    state = 1;
                }
                else
                {
                    with (o16_Mas)
                        scrSfx(soundBrainDoorDamage, 50);
                }
            }
        }
        
        repeat (3)
        {
            var rubble = instance_create(x + scrIRandomRange(4, 12), y + scrIRandomRange(4, 12), o16_Rubble);
            rubble.sprite_index = s16_RubbleB;
            rubble.direction = 90 + scrIRandomRange(-45, 45);
            rubble.speed = scrChoose(1, 1.5, 2);
        }
        
        instance_destroy();
    }
    
    instance_destroy();
    exit;
}

var cblock = instance_place(xCollision, yCollision, o16_ChainBlock);

if (instance_exists(cblock))
{
    if (cblock.state == 0)
    {
        with (o16_Mas)
        {
            scrSfx(soundChainBlock, 50);
            tChainBlock = 0;
        }
        
        with (cblock)
        {
            for (var i = 0; i < 4; i++)
            {
                var b = instance_position(x + 8 + lengthdir_x(16, 90 * i), y + 8 + lengthdir_y(16, 90 * i), o16_ChainBlock);
                
                if (instance_exists(b))
                    b.armed = true;
            }
            
            var fx = scrFX(s16_FxExpl, 1, x + 8, y + 8);
            fx.depth = 50;
            instance_destroy();
        }
    }
    
    instance_destroy();
    exit;
}

var swit = instance_place(xCollision, yCollision, o16_Switch);

if (instance_exists(swit))
{
    with (swit)
    {
        if (state != STATE_CLOSING)
        {
            with (o16_Mas)
                scrSfx(soundSwitchDoorOpen, 50);
            
            t = 0;
            image_index = 2;
            
            if (state == STATE_IDLE)
            {
                with (door)
                {
                    image_index++;
                    state++;
                }
                
                state = STATE_OPEN;
            }
        }
    }
    
    instance_destroy();
    exit;
}

var weakBlock = instance_place(xCollision, yCollision, o16_WeakBlock);

if (instance_exists(weakBlock))
{
    with (o16_Mas)
        scrSfx(soundWeakBlock[scrIRandomRange(0, 4)], 50);
    
    with (weakBlock)
    {
        var fx = scrFX(s16_FxExpl, 1, x + 8, y + 8);
        fx.depth = 50;
        
        repeat (3)
        {
            var rubble = instance_create(x + scrIRandomRange(4, 12), y + scrIRandomRange(4, 12), o16_Rubble);
            rubble.direction = 90 + scrIRandomRange(-45, 45);
            rubble.speed = scrChoose(1, 1.5, 2);
        }
        
        instance_destroy();
    }
    
    instance_destroy();
    exit;
}

var invisiBlock = instance_place(xCollision, yCollision, o16_InvisiBlock);

if (instance_exists(invisiBlock))
    invisiBlock.t = 30;

if (place_meeting(xCollision, yCollision, oBlockD1))
{
    var fx = scrFX(s16_FxWallhit45, 1/3, xCollision - 3, yCollision - 3);
    fx.image_angle = 90;
}
else if (place_meeting(xCollision, yCollision, oBlockD2))
{
    var fx = scrFX(s16_FxWallhit45, 1/3, xCollision + 3, yCollision - 3);
    fx.image_angle = 0;
}
else if (place_meeting(xCollision, yCollision, oBlockD3))
{
    var fx = scrFX(s16_FxWallhit45, 1/3, xCollision + 3, yCollision + 3);
    fx.image_angle = 270;
}
else if (place_meeting(xCollision, yCollision, oBlockD4))
{
    var fx = scrFX(s16_FxWallhit45, 1/3, xCollision - 3, yCollision + 3);
    fx.image_angle = 180;
}
else if ((direction % 90) == 0)
{
    var xFx = xCollision + lengthdir_x(16, direction + 180);
    var yFx = yCollision + lengthdir_y(16, direction + 180);
    var fx = scrFX(s16_FxWallhit90, 1/3, xFx, yFx);
    fx.image_angle = scrWrap(direction + 180, 360);
}
else
{
    var xFx = xTile[0];
    var yFx = yTile[0];
    
    if (xFx == xCollision || yFx == yCollision)
    {
        var fx = scrFX(s16_FxWallhit90, 1/3, xFx, yFx);
        
        if (xFx < xCollision)
            fx.image_angle = 180;
        else if (xFx > xCollision)
            fx.image_angle = 0;
        else if (yFx > yCollision)
            fx.image_angle = 270;
        else if (yFx < yCollision)
            fx.image_angle = 90;
    }
}
