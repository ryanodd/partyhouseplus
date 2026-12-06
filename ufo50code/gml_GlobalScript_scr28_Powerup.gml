function scr28_Powerup()
{
    if (!inGoal && tPowerup == 0)
    {
        var pItem = instance_place(x, y, o28_Powerup);
        
        if (pItem)
        {
            if (pItem.state != 50)
            {
                scrSfx(sfx_powerup00, 55);
                powerupType = pItem.type;
                
                with (pItem)
                    instance_destroy();
                
                powerupTrig = false;
                
                if (powerupType == 0)
                    tPowerup = 360;
                else if (powerupType == 1)
                    tPowerup = 240;
                else if (powerupType == 2)
                    tPowerup = 360;
                else if (powerupType == 3)
                    tPowerup = 420;
                else if (powerupType == 4)
                    tPowerup = 360;
            }
        }
    }
    
    if (tPowerup > 0)
    {
        tPowerup--;
        
        if (powerupType == 0)
        {
            if ((tPowerup % 40) == 0 || tPowerup == 0)
            {
                scrSfx(sfx_shot00, 58);
                
                for (var i = 0; i < 4; i++)
                {
                    var bx = x + lengthdir_x(10, 90 * i);
                    var by = y + lengthdir_y(10, 90 * i);
                    var bul = instance_create(bx, by, o28_Bullet01);
                    bul.direction = 90 * i;
                    bul.speed = 4;
                    bul.dad = id;
                    scrFX(sFX_Flare, 0.5, bx, by);
                }
            }
        }
        else if (powerupType == 1)
        {
            if ((tPowerup % 24) == 0 || tPowerup == 0)
            {
                scrSfx(sfx_plop00, 58);
                var bomb = instance_create(x, y, o28_Bomb);
                bomb.dad = id;
            }
        }
        else if (powerupType == 2)
        {
            if (!powerupTrig)
            {
                mRot = 0;
                mSiz = 0;
                mSine = 0;
                mace[0] = instance_create(x, y, o28_Mace);
                mace[0].dad = id;
                mace[1] = instance_create(x, y, o28_Mace);
                mace[1].dad = id;
                powerupTrig = true;
            }
            else
            {
                mRot -= 5;
                
                if (mRot < 0)
                    mRot += 360;
                
                if (mSiz < 16)
                    mSiz++;
                
                mSine += (dsin(mRot + 90) * 0.15);
                
                for (var i = 0; i < 2; i++)
                {
                    mace[i].x = x + lengthdir_x(mSiz + mSine, mRot + (180 * i));
                    mace[i].y = y + lengthdir_y(mSiz + mSine, mRot + (180 * i));
                }
                
                if (tPowerup == 0)
                {
                    with (mace[0])
                        instance_destroy();
                    
                    with (mace[1])
                        instance_destroy();
                }
            }
        }
        else if (powerupType == 3)
        {
            if (!powerupTrig)
            {
                psychoSlash = true;
                powerupTrig = true;
            }
            
            if (tPowerup == 0)
                psychoSlash = false;
        }
        else if (powerupType == 4)
        {
            if (!powerupTrig)
            {
                megabomb = instance_create(x, y, o28_MegaBomb);
                megabomb.dad = id;
                powerupTrig = true;
            }
            
            if (point_distance(x, y, megabomb.x, megabomb.y) > 12)
            {
                mbdir = point_direction(megabomb.x, megabomb.y, x, y);
                megabomb.xsp += lengthdir_x(0.08, mbdir);
                megabomb.ysp += lengthdir_y(0.08, mbdir);
            }
            
            var mbdir = point_direction(megabomb.x, megabomb.y, x, y + 16);
            megabomb.xsp += lengthdir_x(0.04, mbdir);
            megabomb.ysp += lengthdir_y(0.04, mbdir);
            
            if (tPowerup == 0)
            {
                scrSfx(sfx_explosion00, 85);
                var expl = instance_create(megabomb.x, megabomb.y, o28_Explosion);
                expl.dad = id;
                
                with (megabomb)
                    instance_destroy();
            }
        }
    }
}
