function scr13_ObjectFire(arg0, arg1, arg2)
{
    if (!verify(o13_Game))
        return false;
    
    var xx = arg0;
    var yy = arg1;
    var ang = arg2;
    
    if (scr13_AutoFireCheck(xx, yy, ang, objTeam) != -4 && !objFireTimer && !frozen)
        objFireTimer = 48;
    
    if (objFireTimer && !o13_Game.freezeFrame && o13_Game.dontFreeze == -4)
    {
        if (objAmmo > 0 && (objFireTimer == 48 || objFireTimer == 32 || objFireTimer == 16))
        {
            shootSoundTrig = true;
            scrFX(s13_GunFire, 1/3, x + xx, y + yy);
            
            with (o13_Game)
                screenShake = 16;
            
            var bullet = instance_create(x + xx, y + yy, o13_Bullet);
            bullet.spriteAngle = ang;
            
            if ((ang % 90) != 0)
            {
                bullet.image_index = 1;
                bullet.spriteAngle -= 45;
            }
            
            bullet.direction = ang;
            bullet.speed = 8;
            bullet.owner = id;
            objAmmo--;
            
            if (objAmmo <= 0)
                objSprite = s13_GatlingGunUsed;
            
            if (objFireTimer == 48)
            {
                scr13_FreezeFrame(2, bullet, true);
                scr13_CameraGotoAction(x, y);
                bullet.stopTime = 2;
                bullet.blackScreen = true;
            }
            else if (objFireTimer == 32 || objFireTimer == 16)
            {
                bullet.stopTime = false;
                bullet.blackScreen = false;
            }
        }
        
        objFireTimer--;
        
        if (objFireTimer == 0)
            objArmed = false;
    }
}
