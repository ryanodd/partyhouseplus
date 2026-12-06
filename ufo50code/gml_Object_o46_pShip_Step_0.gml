if (!instance_exists(o46_Mas))
    exit;

if (!active)
    exit;

scrGetInput(num);
dir = scr8dir(holdLeft, holdRight, holdUp, holdDown);

if (dir != -1)
{
    scrMovX(lengthdir_x(mSpeed, dir));
    scrMovY(lengthdir_y(mSpeed, dir));
}

if (holdUp)
{
    if (shipTilt < 20)
        shipTilt += 5;
    else if (shipTilt < 40)
        shipTilt++;
}
else if (holdDown)
{
    if (shipTilt > 20)
        shipTilt -= 5;
    else if (shipTilt > 0)
        shipTilt--;
}
else if (shipTilt < 20)
{
    shipTilt++;
}
else if (shipTilt > 20)
{
    shipTilt--;
}

image_index = round(shipTilt / 10);
var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));
x = clamp(x, _xview + 8, (_xview + 384) - 8);
xx = clamp(xx, _xview + 8, (_xview + 384) - 8);
y = clamp(y, _yview + 8, (_yview + 216) - 8);
yy = clamp(yy, _yview + 8, (_yview + 216) - 8);

if (tFire > 0)
    tFire--;

if (fire1)
{
    if (tFire == 0)
    {
        burstCount++;
        
        if (burstCount < 5)
        {
            if (instance_number(o46_pFire1) < 6)
            {
                with (o46_Mas)
                    scrSfx(soundPlayerShotNormal, 20);
                
                var bbul = instance_create(x + 15, y + 2, o46_pFire1);
                bbul.num = num;
                scrFX(s46_Flare, 1, x + 12, y + 2);
            }
        }
        else
        {
            burstCount = 0;
        }
        
        tFire = fireRate;
        
        if (fireCharge != -1)
        {
            if (fireCharge < 25)
                fireCharge++;
            else
                fireCharge = -1;
        }
    }
}
else
{
    tFire = 0;
    burstCount = 0;
    
    if (fireCharge == -1)
    {
        with (o46_Mas)
            scrSfx(soundPlayerShotCharge, 48);
        
        for (var i = -3; i < 5; i += 2)
        {
            var cbdir = i * 8;
            cbul = instance_create(x + lengthdir_x(12, cbdir), y + 2 + lengthdir_y(12, cbdir), o46_pFire2);
            cbul.direction = cbdir;
            cbul.num = num;
        }
    }
    
    fireCharge = 0;
}

photoX = x + 128;
photoY = y + 2;

if (fire2pressed)
{
    if (photoCharge == photoChargeMax)
    {
        with (o46_Mas)
            scrSfx(soundPhotoTake, 40);
        
        photoCharge = 0;
        photoAimFlicker = 0;
        scrFFrame(8);
        
        if (photoX < (camera_get_view_x(view_get_camera(0)) + 384 + 32))
        {
            var photoXQ = round(photoX / 8) * 8;
            var photoYQ = round(photoY / 8) * 8;
            var polaroid = instance_create(photoXQ, photoYQ, o46_pPhotoBomb);
            
            with (polaroid)
            {
                scr46_Photograph(oEnemy, other.num);
                scr46_Photograph(o46__Environmental, other.num);
                scr46_Photograph(o46__Destructible, other.num);
                scr46_Photograph(o46__PhotoSecret, other.num);
                scr46_Photograph(o46_ePhantomFake, other.num);
                var letter = instance_place(x, y, o46_Letter);
                
                with (letter)
                {
                    if (!trig)
                    {
                        trig = true;
                        global.g46_letters[num] = true;
                        image_index++;
                    }
                }
            }
        }
    }
}

var photoJuice = instance_place(x, y, o46_PhotoJuice);

if (verify(photoJuice))
{
    with (o46_Mas)
        scrSfx(soundPhotoJuiceCollect, 25);
    
    cFlash = 1;
    photoCharge += 200;
    photoCharge = min(photoCharge, photoChargeMax);
    
    with (photoJuice)
        instance_destroy();
}

if (photoCharge < photoChargeMax)
{
    photoCharge++;
    
    if (photoAimFlicker < 10)
        photoAimFlicker++;
    else
        photoAimFlicker = 0;
    
    pFlash = -1;
}
else if (pFlash == -1)
{
    with (o46_Mas)
        scrSfx(soundPhotoReady, 35);
    
    pFlash = 3;
}

if (instance_place(x, y, oBlockPar))
{
    if (room == rm46_PhotoShoot06)
    {
        x = camera_get_view_x(view_get_camera(0)) + 16 + 8;
        xx = x;
        y = camera_get_view_y(view_get_camera(0)) + 64 + 8;
        yy = y;
    }
    else
    {
        repeat (2)
            event_user(0);
    }
}

if (damaged == 0)
{
    var bullet = instance_place(x, y, o46__eBulletPar);
    var enemy = instance_place(x, y, oEnemy);
    
    if (verify(bullet))
    {
        event_user(0);
        
        with (bullet)
        {
            if (!invincible)
                instance_destroy();
        }
    }
    else if (verify(enemy))
    {
        event_user(0);
    }
}
else if (damaged == 1)
{
    if (tDamaged < 80)
    {
        tDamaged++;
    }
    else
    {
        tDamaged = 0;
        damaged = 0;
    }
}

var lifeItem = instance_place(x, y, o46_LifeItem);

if (verify(lifeItem))
{
    with (o46_Mas)
        scrSfx(soundLifeGet, 70);
    
    if (o46_Mas.shipLife[num] < 2)
    {
        o46_Mas.shipLife[num]++;
        sprite_index = sNormal[num];
    }
    else
    {
        scr46_score(1000, num);
    }
    
    cFlash = 1;
    
    with (lifeItem)
        instance_destroy();
}
