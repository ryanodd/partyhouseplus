if (!verify(o40_Mas))
    exit;

if (state != 9)
    scrGetInput(0);

var xv = camera_get_view_x(view_get_camera(0));
var yv = camera_get_view_y(view_get_camera(0));
var onMPlat = false;

if (place_meeting(x, y + 1, o40_Platform))
    onMPlat = true;

if (tMove > 0)
    tMove--;

if (state == 0)
{
    var ladderUp = instance_position(x, y, o40_Ladder);
    var ladderDown = instance_position(x, y + 16, o40_Ladder);
    
    if (fire2pressed)
    {
        if (!place_meeting(x, y - 1, oBlockPar))
        {
            sprite_index = s40_pRun;
            image_index = 0;
            ySpeed = -2;
            state = 1;
        }
    }
    else if (fire1pressed)
    {
        sprite_index = s40_pStab;
        image_index = 0;
        stab = instance_create(x + (11 * face), y + 2, o40_PlayerAtt);
        stab.face = face;
        stab.attPower = attPower;
        stab.image_index = attPower - 1;
        
        if (weapon == 0)
        {
            scrSfx(sfx_slash00, 50, false, false);
        }
        else
        {
            scrSfx(sfx_magic00, 50, false, false);
            var beam = instance_create(x + (18 * face), y + 2, o40_PlayerAtt2);
            beam.face = face;
        }
        
        state = 3;
    }
    else if ((pressUp && verify(ladderUp)) || (pressDown && verify(ladderDown)))
    {
        sprite_index = s40_pClimb;
        image_index = 0;
        
        if (verify(ladderUp))
        {
            y -= climbSpeed;
            x = ladderUp.x + 8;
        }
        else
        {
            y += climbSpeed;
            x = ladderDown.x + 8;
        }
        
        xx = x;
        state = 4;
    }
    else
    {
        if (!instance_place(x, y + 1, oBlockPar) && !instance_place(x, y + 1, oCliff))
        {
            sprite_index = s40_pRun;
            image_index = 0;
            state = 1;
        }
        else
        {
            if (holdLeft)
            {
                xMov = -1;
                face = -1;
            }
            else if (holdRight)
            {
                xMov = 1;
                face = 1;
            }
            else
            {
                xMov = 0;
            }
            
            if (xMov != 0)
            {
                if (sprite_index == s40_pIdle)
                {
                    sprite_index = s40_pRun;
                    image_index = 2;
                }
                
                if (tMove == 0)
                {
                    tMove = 4;
                    image_index = (image_index + 1) % 3;
                    scrMovX(2 * xMov);
                }
            }
            else
            {
                sprite_index = s40_pIdle;
                image_index = 0;
            }
        }
        
        if (pressUp)
        {
            var door = instance_place(x, y, o40_Door);
            
            if (verify(door))
            {
                x = door.oX + 8;
                y = door.oY + 8;
                xTran = 0;
                yTran = 0;
                rTrans = 1;
            }
        }
    }
    
    var npc = instance_place(x, y, o40__npc);
    
    if (verify(npc))
    {
        if (x == (npc.x + 8) && npc.state == 0)
        {
            sprite_index = s40_pIdle;
            image_index = 0;
            face = npc.face * -1;
            state = 9;
            npc.state = 1;
        }
    }
}
else if (state == 1)
{
    if (tMove == 0)
    {
        tMove = 5;
        scrMovX(2 * xMov);
    }
    
    ySpeed += 0.08;
    ySpeed = min(ySpeed, ySpeedMax);
    var land = scrMovGrav(ySpeed);
    
    if (jumpAtt == 0)
    {
        if (fire1pressed)
        {
            jumpAtt = 1;
            sprite_index = s40_pStab;
            image_index = 0;
            stab = instance_create(x + (11 * face), y + 2, o40_PlayerAtt);
            stab.face = face;
            stab.attPower = attPower;
            stab.image_index = attPower - 1;
            
            if (weapon == 0)
            {
                scrSfx(sfx_slash00, 50, false, false);
            }
            else
            {
                scrSfx(sfx_magic00, 50, false, false);
                var beam = instance_create(x + (18 * face), y + 2, o40_PlayerAtt2);
                beam.face = face;
            }
        }
    }
    else if (jumpAtt == 1)
    {
        if (verify(stab))
        {
            stab.x = x + (11 * face);
            stab.y = y + 2;
        }
        
        if (tAttack < 10)
        {
            tAttack++;
        }
        else
        {
            tAttack = 0;
            sprite_index = s40_pRun;
            image_index = 0;
            
            with (stab)
                instance_destroy();
        }
    }
    
    if (land == 2)
    {
        scrSfx(sfx_land00, 55, false, false);
        sprite_index = s40_pCrouch;
        image_index = 0;
        
        with (stab)
            instance_destroy();
        
        jumpAtt = 0;
        tAttack = 0;
        ySpeed = 0;
        state = 2;
    }
}
else if (state == 2)
{
    if (tCrouch < 10)
    {
        tCrouch++;
    }
    else
    {
        tCrouch = 0;
        sprite_index = s40_pIdle;
        image_index = 0;
        state = 0;
    }
}
else if (state == 3)
{
    if (tAttack < 10)
    {
        tAttack++;
    }
    else
    {
        tAttack = 0;
        sprite_index = s40_pIdle;
        image_index = 0;
        
        with (stab)
            instance_destroy();
        
        state = 0;
    }
}
else if (state == 4)
{
    if (pressLeft)
        face = -1;
    else if (pressRight)
        face = 1;
    
    if (tClimb < 5)
    {
        tClimb++;
    }
    else
    {
        if (holdUp)
        {
            tClimb = 0;
            
            if (!place_meeting(x, (y - climbSpeed) + 1, oBlockPar))
            {
                image_index++;
                y -= climbSpeed;
            }
            
            if (!position_meeting(x, y + 6, o40_Ladder) && y < (camera_get_view_y(view_get_camera(0)) + 192))
            {
                tClimb = 0;
                sprite_index = s40_pIdle;
                image_index = 0;
                y = (floor(y / 16) * 16) + 8;
                yy = y;
                state = 0;
            }
        }
        else if (holdDown)
        {
            tClimb = 0;
            image_index++;
            y += climbSpeed;
            
            if (place_meeting(x, (y + climbSpeed) - 1, oBlockPar))
            {
                tClimb = 0;
                
                while (!place_meeting(x, y + 1, oBlockPar))
                    y++;
                
                sprite_index = s40_pIdle;
                image_index = 0;
                yy = y;
                state = 0;
            }
        }
        
        var _node = instance_place(x, y, o40_Secret02node);
        
        if (instance_exists(_node))
        {
            with (_node.dad)
                nodeHit = _node.num;
        }
    }
}
else if (state == 8)
{
    if (stepEgg == 0)
    {
        if (fire1pressed || fire2pressed)
        {
            scrSfx(sfx_crack00, 70);
            image_index++;
            stepEgg = 1;
        }
    }
    else if (stepEgg == 1)
    {
        if (tEgg < 5)
        {
            tEgg++;
        }
        else
        {
            tEgg = 0;
            image_index++;
            stepEgg = 2;
        }
    }
    else if (stepEgg == 2)
    {
        if (fire1pressed || fire2pressed)
        {
            scrSfx(sfx_burst00, 71);
            stepEgg = 0;
            sprite_index = s40_pCrouch;
            image_index = 0;
            var egg1 = instance_create(x - 6, y, o40_FxEggShell);
            egg1.face = -1;
            egg1.image_index = 3;
            var egg2 = instance_create(x + 6, y, o40_FxEggShell);
            egg2.face = 1;
            egg2.image_index = 4;
            o40_Mas.life--;
            state = 2;
        }
    }
}

if (state != 4 && state != 50 && !onMPlat && rTrans == 0)
{
    yy = max(yy, yv + 24);
    y = max(y, yv + 24);
}

if (rTrans == 0)
{
    if (x <= (xv + 64))
    {
        xTran = -8;
        rTrans = 1;
    }
    else if (x >= ((xv + 384) - 64))
    {
        xTran = 8;
        rTrans = 1;
    }
    else if (y <= (yv + 16))
    {
        yTran = -16;
        rTrans = 1;
    }
    else if (y >= ((yv + 216) - 16))
    {
        yTran = 16;
        rTrans = 1;
    }
}

if (rTrans == 1)
{
    var plat = instance_place(x, y + 16, o40_Platform);
    
    if (verify(plat))
    {
        plat.x += xTran;
        plat.y += yTran;
    }
    
    x += xTran;
    y += yTran;
    
    if (x > room_width)
        x -= room_width;
    else if (x < 0)
        x += room_width;
    
    xx = x;
    yy = y;
    xTran = 0;
    yTran = 0;
    set_view(scrQuantize(x, 256, 1) - 64, scrQuantize(y, 192, 1) - 16);
    scr40_InstanceControl(0);
    
    if (state != 50)
    {
        o40_Mas.tTrans = 0;
        
        if (state != 99)
            pState = state;
        
        if (state == 4)
            state = 98;
        else
            state = 99;
    }
    else
    {
        o40_Mas.tTrans = 99;
    }
    
    o40_Mas.rTrans = 1;
    rTrans = 0;
}

var treasure = instance_place(x, y, o40_Treasure);

if (verify(treasure))
{
    if (treasure.step == 1)
    {
        scrSfx(sfx_coin00, 70);
        o40_Mas.points += treasure.worth;
        
        with (treasure)
            instance_destroy();
    }
}

var _item = instance_place(x, y, o40_Item);

if (verify(_item))
{
    scrSfx(sfx_score02, 70);
    scr40_Item(_item.conType);
    
    with (_item)
        instance_destroy();
}

var death = false;
var b = instance_place(x, y, o40__Projectile);

with (b)
{
    if (dangerous)
        death = true;
    
    if (destroyOnTouch)
        instance_destroy();
}

if (instance_place(x, y, oHarm) || instance_place(x, y, oEnemy) || instance_place(x, y, oBlockPar))
    death = true;

if (death)
{
    if (state < 8)
    {
        with (o40_PlayerAtt)
            instance_destroy();
        
        o40_Mas.reSpawn = 1;
        instance_destroy();
    }
}

if (state == 50)
{
    if (holdLeft)
        x -= 4;
    
    if (holdRight)
        x += 4;
    
    if (holdUp)
        y -= 4;
    
    if (holdDown)
        y += 4;
}
