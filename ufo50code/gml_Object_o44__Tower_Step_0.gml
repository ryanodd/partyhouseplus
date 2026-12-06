if (tUpgradeFx > 0)
    tUpgradeFx--;

if (tFireBuffFx > 0)
    tFireBuffFx--;

if (!active)
    exit;

depth = (camera_get_view_y(view_get_camera(0)) + 216) - y - 16;

if (t > 0)
{
    t--;
    exit;
}

var enemy = instance_nearest(x + 8, y + 8, o44__Enemy);

if (enemyTrack[type])
{
    if (enemyTracked != -4)
    {
        if (instance_exists(enemyTracked))
        {
            if (point_distance(x + 8, y + 8, enemyTracked.x, enemyTracked.y) < 48)
                enemy = enemyTracked;
            else
                enemyTracked = -4;
        }
        else
        {
            enemyTracked = -4;
        }
    }
}

if (verify(enemy))
{
    if (point_distance(x + 8, y + 8, enemy.x, enemy.y) < (triggerRange[type] * 16))
    {
        enemyTracked = enemy;
        var pdir = point_direction(x + 8, y + 8, enemy.x, enemy.y);
        pdir = scrWrap(round(pdir / 5) * 5, 360);
        
        if (pdir > 90 && pdir < 270)
            faceLeft = true;
        else
            faceLeft = false;
        
        var xShot = round(x + 8 + lengthdir_x(6, pdir));
        var yShot = round(y + 8 + lengthdir_y(6, pdir));
        
        if (type == TYPE_FIREBALL_II)
            pdir = scrWrap(pdir + (scrIRandomRange(-3, 3) * 10), 360);
        
        var ob = instance_create(xShot, yShot, o44__pShot);
        ob.direction = pdir;
        ob.sprite_index = weaponSprite[type];
        ob.damage = weaponPower[type];
        ob.speed = weaponSpeed[type];
        ob.t = weaponTime[type];
        ob.slow = weaponSlow[type];
        
        if (type == TYPE_FIREBALL_I)
        {
            ob.piercing = true;
            ob.fireAttack = true;
        }
        else if (type == TYPE_FIREBALL_II)
        {
            ob.piercing = true;
            ob.fireAttack = true;
        }
        else if (type == TYPE_BOW)
        {
            ob.antiAir = true;
        }
        else if (type == TYPE_WHEEL)
        {
            ob.penetrate = true;
        }
        else if (type == TYPE_TAR)
        {
            ob.flammable = ob.slow;
        }
        
        if (type == TYPE_SPEAR_I || type == TYPE_SPEAR_II || type == TYPE_BOW)
        {
            ob.image_speed = 0;
            var rdir = round(pdir / 45) * 45;
            
            if ((rdir % 90) != 0)
                ob.image_index = 1;
            
            ob.image_angle = floor(rdir / 90) * 90;
        }
        
        ob.damageBuff = floor(ob.damage * 0.5);
        ob.damage += ob.damageBuff * fireBuff;
        
        if (ob.slow > 0)
            ob.slow += ob.slow * 0.5 * fireBuff;
        
        t = reloadTime[type];
    }
}
