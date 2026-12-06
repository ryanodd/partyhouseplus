var aimb = 90 - (90 * face) - (aim * face);
aimb = scrWrap(aimb, 360);
var xb = round(x + lengthdir_x(24, aimb));
var yb = round(y + 12 + lengthdir_y(24, aimb));

if (state == 3)
    yb += 6;

var fx = instance_create(xb, yb, oFx2);
fx.sprite_index = s24_FxFlare;
fx.image_xscale = face;
fx.depth = depth - 1;

if ((aimb % 90) != 0)
    fx.image_index = 1;

if (aimb == 225 || aimb == 315)
    fx.image_yscale = -1;

switch (weaponCurr)
{
    case 0:
        var rep = 1;
        
        if (chargeShot)
            rep = 2;
        
        for (var i = 0; i < rep; i++)
        {
            var bul = instance_create(xb, yb, o24_Fireball);
            bul.direction = aimb;
            bul.face = face;
            
            if ((aimb % 90) != 0)
                bul.image_index = 3;
            
            if (aimb == 225 || aimb == 315)
                bul.yface = -1;
            
            if (!chargeShot)
            {
                with (o24_Mas)
                    scrSfx(soundShotFireNormal, 30);
            }
            else
            {
                with (o24_Mas)
                    scrSfx(soundShotFireCharge, 31);
                
                bul.sineMode = true;
                bul.sine = 90 + (180 * i);
                bul.speed = 10;
            }
        }
        
        break;
    
    case 1:
        for (var i = -2; i < 3; i++)
        {
            var bul = instance_create(xb, yb, o24_Spreadshot);
            bul.direction = aimb + (20 * i);
            
            if ((i % 2) == 0)
                bul.image_index = 0;
            else
                bul.image_index = 2;
            
            if (!chargeShot)
            {
                with (o24_Mas)
                    scrSfx(soundShotSpreadNormal, 30);
            }
            else
            {
                with (o24_Mas)
                    scrSfx(soundShotSpreadCharge, 31);
                
                bul.wall = true;
                bul.sprite_index = s24_SpreadshotB;
                bul.image_speed = 0.25;
            }
        }
        
        break;
    
    case 2:
        if (instance_number(o24__PWeaponPar) >= 2)
        {
            if (verify(homeShot[1]))
            {
                with (homeShot[1])
                    instance_destroy();
            }
        }
        
        if (verify(homeShot[0]))
            homeShot[1] = homeShot[0];
        
        var bul = instance_create(xb, yb, o24_Homeshot);
        bul.dir = aimb;
        homeShot[0] = bul;
        
        if (!chargeShot)
        {
            with (o24_Mas)
                scrSfx(soundShotHomingNormal, 30);
        }
        else
        {
            with (o24_Mas)
                scrSfx(soundShotHomingCharge, 31);
            
            bul.spd = 8;
            bul.s1 = s24_HomeshotB;
            bul.s2 = s24_HomeshotBTrail;
            bul.charged = true;
        }
        
        break;
    
    case 3:
        var bul = instance_create(xb, yb, o24_Fireball);
        bul.direction = aimb;
        bul.sprite_index = s24_Weakshot;
        bul.attPow = 8;
        bul.face = face;
        
        if (!chargeShot)
        {
            with (o24_Mas)
                scrSfx(soundShotWeakNormal, 30);
            
            bul.t = 8;
            bul.speed = 7;
        }
        else
        {
            with (o24_Mas)
                scrSfx(soundShotWeakCharge, 31);
        }
        
        break;
}

sTop = s24_PlayerTopFire;
tAtt = 6;
