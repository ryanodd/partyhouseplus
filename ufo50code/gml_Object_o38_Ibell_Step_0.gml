scrGetInput(0);
firerate = 8;
bmax = 3;

if (state == 0)
{
    if (holdDown)
    {
        if (!crouch)
        {
            yy += 8;
            y += 8;
            sprite_index = ssCrouch;
            image_index = 0;
            image_speed = 0;
            mask_index = s38_IbellCrouchHitbox;
            aimUp = false;
            crouch = true;
        }
    }
    else if (crouch)
    {
        yy -= 8;
        y -= 8;
        sprite_index = ssIbell;
        image_index = 0;
        mask_index = s38_IbellHitbox;
        crouch = false;
        
        if (place_meeting(x, y, oBlockPar))
        {
            while (place_meeting(x, y, oBlockPar))
                x -= xdirPre;
            
            xx = x;
        }
    }
    
    if (crouch)
    {
        if (holdLeft)
            face = -1;
        else if (holdRight)
            face = 1;
    }
    else
    {
        if (holdUp)
        {
            if (!aimUp)
            {
                aimUp = true;
                sprite_index = ssUp;
            }
        }
        else if (aimUp)
        {
            aimUp = false;
            sprite_index = ssIbell;
        }
        
        if (holdLeft)
        {
            face = -1;
            
            if (!run)
            {
                run = true;
                image_index = 1;
                image_speed = 0.16666666666666666;
            }
            
            if (!place_meeting(x - 1, y, oBlockPar))
            {
                if (xsp > -xspMax)
                    xsp -= (acc * fric);
            }
            else if (abs(xsp) > 0.1)
            {
                xsp *= 0.8;
            }
            else
            {
                xsp = 0;
            }
        }
        else if (holdRight)
        {
            face = 1;
            
            if (!run)
            {
                run = true;
                image_index = 1;
                image_speed = 0.16666666666666666;
            }
            
            if (!place_meeting(x + 1, y, oBlockPar))
            {
                if (xsp < xspMax)
                    xsp += (acc * fric);
            }
            else if (abs(xsp) > 0.1)
            {
                xsp *= 0.8;
            }
            else
            {
                xsp = 0;
            }
        }
    }
    
    if (!(holdLeft || holdRight) || crouch)
    {
        if (run)
        {
            run = false;
            image_index = 0;
            image_speed = 0;
        }
        
        if (abs(xsp) > dec)
        {
            if (xsp > 0)
                xsp -= (dec * fric);
            else
                xsp += (dec * fric);
        }
        else
        {
            xsp = 0;
        }
    }
    
    xsp = clamp(xsp, -xspMax, xspMax);
    
    if (xsp != 0)
    {
        xdirPre = sign(xsp);
        scrMovX(xsp);
    }
    
    var yCrouchOff = 0;
    
    if (crouch)
        yCrouchOff = -8;
    
    if (!place_meeting(x, y + 1, oBlockPar) && !collision_line(x - 6, y + 16 + yCrouchOff, x + 6, y + 16 + yCrouchOff, oCliff, 0, 0))
        fallBuffer++;
    else
        fallBuffer = 0;
    
    if (fallBuffer == 5)
    {
        fallBuffer = 0;
        jumpBuffer = 0;
        
        if (crouch)
        {
            yy -= 8;
            y -= 8;
            sprite_index = ssIbell;
            mask_index = s38_IbellHitbox;
            crouch = false;
            
            if (place_meeting(x, y, oBlockPar))
            {
                while (place_meeting(x, y, oBlockPar))
                    x -= xdirPre;
                
                xx = x;
            }
        }
        
        run = false;
        image_speed = 0;
        image_index = 1;
        state = 1;
    }
    else if (fire2pressed)
    {
        jumpBuffer = 1;
    }
    
    if (jumpBuffer > 0)
    {
        fallBuffer = 0;
        jumpBuffer = 0;
        
        if (holdDown && !place_meeting(x, y + 1, oBlockPar))
        {
            yy += 1;
            y += 1;
            ysp = 0;
        }
        else
        {
            y -= 2;
            ysp = -3.1;
            varijump = true;
        }
        
        if (crouch)
        {
            yy -= 8;
            y -= 8;
            sprite_index = ssIbell;
            mask_index = s38_IbellHitbox;
            crouch = false;
            
            if (place_meeting(x, y, oBlockPar))
            {
                while (place_meeting(x, y, oBlockPar))
                    x -= xdirPre;
                
                xx = x;
            }
        }
        
        run = false;
        image_index = 1;
        image_speed = 0;
        state = 1;
    }
    else if (pressUp)
    {
        var _door = instance_place(x, y, o38_DoorZoom);
        
        if (verify(_door))
        {
            if (_door.active)
            {
                with (o38_Mas)
                {
                    scrSfx(soundEnterDoor, 80);
                    gameMode = MODE_OVERWORLD;
                    door = _door;
                    state = 21;
                }
                
                scr38_InstanceControl(4);
                instance_destroy();
            }
        }
    }
}
else if (state == 1)
{
    if (holdUp)
    {
        if (!aimUp)
        {
            aimUp = true;
            aimDown = false;
            sprite_index = ssUp;
            image_index = 1;
        }
    }
    else if (holdDown)
    {
        if (!aimDown)
        {
            aimDown = true;
            aimUp = false;
            sprite_index = ssDown;
            image_index = 0;
        }
    }
    else if (aimUp || aimDown)
    {
        aimUp = false;
        aimDown = false;
        sprite_index = ssIbell;
        image_index = 1;
    }
    
    if (holdLeft)
    {
        if (xsp > -xspMax)
            xsp -= accAir;
    }
    else if (holdRight)
    {
        if (xsp < xspMax)
            xsp += accAir;
    }
    else if (abs(xsp) > accAir)
    {
        if (xsp > 0)
            xsp -= accAir;
        else
            xsp += accAir;
    }
    else
    {
        xsp = 0;
    }
    
    xsp = clamp(xsp, -xspMax, xspMax);
    
    if (xsp != 0)
    {
        scrMovX(xsp);
        xdirPre = sign(xsp);
    }
    
    var floaty = 0;
    
    if (global.g38_item[ITEM_WING_BOOTS] && ysp > 0 && fire2)
        floaty = -0.1;
    
    if (ysp < yspMax)
        ysp += (grav + floaty);
    
    ysp = min(ysp, yspMax);
    
    if (varijump)
    {
        if (!fire2)
            varijump = false;
    }
    
    if (!varijump)
    {
        if (ysp < -0.3)
            ysp *= 0.5;
    }
    
    if (jumpBuffer > 0)
        jumpBuffer--;
    
    if (fire2pressed)
        jumpBuffer = 5;
    
    var jumptest = scrMovGrav(ysp);
    
    if (jumptest == 1)
    {
        ysp *= 0.6;
    }
    else if (jumptest == 2)
    {
        ysp = 0;
        aimDown = false;
        image_index = 0;
        
        if (holdDown)
        {
            yy += 8;
            y += 8;
            sprite_index = ssCrouch;
            image_speed = 0;
            mask_index = s38_IbellCrouchHitbox;
            aimUp = false;
            crouch = true;
        }
        else if (!(holdLeft || holdRight))
        {
            image_speed = 0;
        }
        else
        {
            run = true;
            image_speed = 0.16666666666666666;
        }
        
        state = 0;
    }
}
else if (state == 9)
{
    if (holdLeft)
    {
        if (xsp > -xspMax)
            xsp -= accAir;
    }
    else if (holdRight)
    {
        if (xsp < xspMax)
            xsp += accAir;
    }
    
    xsp = clamp(xsp, -xspMax, xspMax);
    
    if (xsp != 0)
        scrMovX(xsp);
    
    if (ysp < yspMax)
        ysp += grav;
    
    ysp = min(ysp, yspMax);
    var jumptest = scrMovGrav(ysp);
    
    if (jumptest == 1)
    {
        ysp *= 0.6;
    }
    else if (jumptest == 2)
    {
        ysp = 0;
        image_index = 0;
        
        if (holdDown)
        {
            yy += 8;
            y += 8;
            sprite_index = ssCrouch;
            image_speed = 0;
            mask_index = s38_IbellCrouchHitbox;
            aimUp = false;
            crouch = true;
        }
        else if (holdUp)
        {
            aimUp = true;
            sprite_index = ssUp;
        }
        else if (!(holdLeft || holdRight))
        {
            sprite_index = ssIbell;
            image_speed = 0;
        }
        else
        {
            run = true;
            sprite_index = ssIbell;
            image_speed = 0.16666666666666666;
        }
        
        state = 0;
    }
}

if (state != 9)
{
    if (damaged > 0)
        damaged--;
    
    if (state != 2)
    {
        if (fire1)
        {
            if (!(fire1pressed || autofire >= firerate))
            {
                autofire++;
            }
            else if (instance_number(o38_PBeam2) < bmax)
            {
                with (o38_Mas)
                    scrSfx(soundIsabellShotDefault, 30);
                
                autofire = 0;
                var yShotOff;
                
                if (!crouch)
                    yShotOff = 0;
                else
                    yShotOff = -2;
                
                var beam;
                
                if (aimUp)
                {
                    beam = instance_create(x, y - 20, o38_PBeam2);
                    beam.rotate = 1;
                    beam.pushdir = 90;
                    beam.image_angle = 90;
                    var fx = scrFX(s38_Flash3, 0.5, x, y - 18);
                    fx.depth = -50;
                    fx.image_angle = 90;
                    
                    if (face == -1)
                    {
                        beam.x -= 1;
                        fx.x -= 1;
                    }
                }
                else if (aimDown)
                {
                    beam = instance_create(x + 1, y + 24, o38_PBeam2);
                    beam.rotate = 2;
                    beam.pushdir = 270;
                    beam.image_angle = 270;
                    var fx = scrFX(s38_Flash3, 0.5, x + 1, y + 22);
                    fx.depth = -50;
                    fx.image_angle = 270;
                    
                    if (face == -1)
                    {
                        beam.x -= 1;
                        fx.x -= 1;
                    }
                }
                else
                {
                    beam = instance_create(x + (16 * face), y + 4 + yShotOff, o38_PBeam2);
                    beam.face = face;
                    beam.pushdir = 90 - (90 * face);
                    var fx = scrFX(s38_Flash3, 0.5, x + (14 * face), y + 4 + yShotOff);
                    fx.depth = -50;
                    fx.image_xscale = face;
                }
                
                beam.damage = bdamage;
                beam.depth = depth - 1;
                
                if (global.g38_item[ITEM_PHANTOM_FIRE])
                {
                    with (o38_Mas)
                        scrSfx(soundIsabellPhantomFire, 31);
                    
                    beam.phantom = true;
                    beam.image_index = 1;
                }
                
                if (global.g38_item[ITEM_CRAWL_BOMBS])
                {
                    beam.bomb = true;
                    beam.bombdir = bcrawldir;
                    bcrawldir *= -1;
                }
                
                if (global.g38_item[ITEM_SNIPE_SHOT] && global.g38_coin > 0 && fire1pressed)
                {
                    with (o38_Mas)
                        scrSfx(soundIsabellSnipeShot, 32);
                    
                    scr38_ResourceSpend(0, 1);
                    beam.damage = bdamage * 3;
                    beam.image_index = 2;
                    instance_create(x, y, o38_CoinFX);
                }
                
                if (global.g38_item[ITEM_ASSIST_SHOT] && instance_number(o38_PShot2) == 0)
                {
                    if (aimUp)
                    {
                        for (var i = -1; i < 2; i += 2)
                        {
                            beam = instance_create(x, y - 20, o38_PShot2);
                            beam.pushdir = 90;
                            beam.direction = 90 + (30 * i);
                            
                            if (face == -1)
                                beam.x -= 1;
                        }
                    }
                    else if (aimDown)
                    {
                        for (var i = -1; i < 2; i += 2)
                        {
                            beam = instance_create(x, y + 24, o38_PShot2);
                            beam.pushdir = 270;
                            beam.direction = 270 + (30 * i);
                            
                            if (face == -1)
                                beam.x -= 1;
                        }
                    }
                    else
                    {
                        for (var i = -1; i < 2; i += 2)
                        {
                            beam = instance_create(x + (16 * face), y + 4 + yShotOff, o38_PShot2);
                            beam.pushdir = 90 - (90 * face);
                            beam.direction = (90 - (face * 90)) + (30 * i);
                        }
                    }
                }
            }
        }
        else
        {
            autofire = 0;
        }
    }
}

var enemy = instance_place(x, y, oEnemy);
var harm = instance_place(x, y, o38__hazard);
var ddeal = 0;

if (verify(enemy))
    ddeal = enemy.damageValue;

if (verify(harm))
    ddeal = harm.damageValue;

if (ddeal > 0 && damaged == 0)
{
    if (global.g38_item[ITEM_LEGENDARY_ARMOR])
        ddeal = ceil(ddeal * 0.5);
    
    global.g38_lives -= ddeal;
    
    with (instance_create(x, y - 12, o38_HPfloat))
        str = "-" + string(ddeal);
    
    if (global.g38_lives < 1)
        death = true;
    
    if (!death)
    {
        with (o38_Mas)
            scrSfx(soundIsabellDamage, 50);
    }
    
    aimUp = false;
    aimDown = false;
    
    if (crouch)
    {
        yy -= 8;
        y -= 8;
        mask_index = s38_IbellHitbox;
        crouch = false;
        
        if (place_meeting(x, y, oBlockPar))
        {
            while (place_meeting(x, y, oBlockPar))
                x -= xdirPre;
            
            xx = x;
        }
    }
    
    sprite_index = ssHurt;
    ysp = -2.5;
    xsp = -(face * 0.8);
    state = 9;
    scrFFrame(8);
    damaged = 120;
}

scr38_Player();

if (place_meeting(x, y, o38_Acidpit))
    wet = true;
else
    wet = false;

if (y > (camera_get_view_y(view_get_camera(0)) + 256))
{
    global.g38_lives = 0;
    death = true;
}

if (x < (camera_get_view_x(view_get_camera(0)) + 8))
{
    x = camera_get_view_x(view_get_camera(0)) + 8;
    xx = x;
    xsp = 0;
}
else if (x > ((camera_get_view_x(view_get_camera(0)) + 384) - 8))
{
    x = (camera_get_view_x(view_get_camera(0)) + 384) - 8;
    xx = x;
    xsp = 0;
}

if (death)
{
    with (o38_Mas)
        scrSfx(soundIsabellDie, 80);
    
    var fx = scrFX(s38_IbellDie, 0.01, x, y);
    fx.flickerMode = true;
    fx.vspeed = -0.5;
    fx.image_xscale = face;
    fx.depth = -100;
    instance_destroy();
}
