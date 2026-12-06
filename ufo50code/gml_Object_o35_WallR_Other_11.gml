var _facing_dir = o35_Game.pDir;
spriteCheckX = o35_Game.pX + lengthdir_x(1, _facing_dir - 90);
spriteCheckY = o35_Game.pY + lengthdir_y(1, _facing_dir - 90);
event_user(0);

if (spriteCheckDraw != -1)
{
    Nindex = 0;
    Nsprite = spriteCheckDraw;
}
else
{
    spriteCheckX = o35_Game.pX + lengthdir_x(1, _facing_dir - 90) + lengthdir_x(1, _facing_dir);
    spriteCheckY = o35_Game.pY + lengthdir_y(1, _facing_dir - 90) + lengthdir_y(1, _facing_dir);
    event_user(0);
    Nindex = 1;
    Nsprite = spriteCheckDraw;
    
    if (Nsprite == -1)
    {
        if ((_facing_dir % 180) != 0)
        {
            spriteCheckX = o35_Game.pX + lengthdir_x(2, _facing_dir - 90);
            spriteCheckY = o35_Game.pY + lengthdir_y(1, _facing_dir - 90) + lengthdir_y(1, _facing_dir);
        }
        else
        {
            spriteCheckX = o35_Game.pX + lengthdir_x(1, _facing_dir - 90) + lengthdir_x(1, _facing_dir);
            spriteCheckY = o35_Game.pY + lengthdir_y(2, _facing_dir - 90);
        }
        
        event_user(0);
        FNsprite = spriteCheckDraw;
        FNindex = 0;
        
        if (FNsprite == -1)
        {
            FNindex = 2;
            
            if ((_facing_dir % 180) != 0)
            {
                spriteCheckX = o35_Game.pX + lengthdir_x(2, _facing_dir - 90);
                spriteCheckY = o35_Game.pY + lengthdir_y(1, _facing_dir - 90) + lengthdir_y(2, _facing_dir);
            }
            else
            {
                spriteCheckX = o35_Game.pX + lengthdir_x(1, _facing_dir - 90) + lengthdir_x(2, _facing_dir);
                spriteCheckY = o35_Game.pY + lengthdir_y(2, _facing_dir - 90);
            }
            
            event_user(0);
            FNsprite = spriteCheckDraw;
        }
    }
}

spriteCheckX = o35_Game.pX + lengthdir_x(1, _facing_dir - 90) + lengthdir_x(1, _facing_dir);
spriteCheckY = o35_Game.pY + lengthdir_y(1, _facing_dir - 90) + lengthdir_y(1, _facing_dir);
event_user(0);

if (spriteCheckDraw != -1)
{
    Findex = 0;
    Fsprite = spriteCheckDraw;
}
else
{
    if ((_facing_dir % 180) != 0)
    {
        spriteCheckX = o35_Game.pX + lengthdir_x(1, _facing_dir - 90);
        spriteCheckY = o35_Game.pY + lengthdir_y(1, _facing_dir - 90) + lengthdir_y(2, _facing_dir);
    }
    else
    {
        spriteCheckX = o35_Game.pX + lengthdir_x(1, _facing_dir - 90) + lengthdir_x(2, _facing_dir);
        spriteCheckY = o35_Game.pY + lengthdir_y(1, _facing_dir - 90);
    }
    
    event_user(0);
    Findex = 2;
    Fsprite = spriteCheckDraw;
}

spriteCheckX = o35_Game.pX + lengthdir_x(1, _facing_dir - 90) + lengthdir_x(2, _facing_dir);
spriteCheckY = o35_Game.pY + lengthdir_y(1, _facing_dir - 90) + lengthdir_y(2, _facing_dir);
event_user(0);

if (spriteCheckDraw != -1)
    FFindex = 0;
else
    FFindex = 1;
