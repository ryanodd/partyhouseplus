var _facing_dir = o35_Game.pDir % 360;
spriteCheckX = o35_Game.pX + lengthdir_x(2, _facing_dir);
spriteCheckY = o35_Game.pY + lengthdir_y(2, _facing_dir);
FLcrop = 0;
FRcrop = 0;
event_user(0);

if (spriteCheckDraw != -1)
{
    FFsprite = -1;
    FLsprite = spriteCheckDraw;
    FLindex = 0;
    FLcrop = -8;
    FRsprite = spriteCheckDraw;
    FRindex = 0;
    FRcrop = -8;
}
else
{
    spriteCheckX = o35_Game.pX + lengthdir_x(3, _facing_dir);
    spriteCheckY = o35_Game.pY + lengthdir_y(3, _facing_dir);
    event_user(0);
    
    if (spriteCheckDraw != -1)
    {
        FFsprite = spriteCheckDraw;
        FLsprite = spriteCheckDraw;
        FLindex = 1;
        FRsprite = spriteCheckDraw;
        FRindex = 1;
    }
    else
    {
        FFsprite = spriteCheckDraw;
        FLindex = 2;
        FRindex = 2;
    }
    
    switch (_facing_dir)
    {
        case 90:
        case 270:
            spriteCheckX = o35_Game.pX + lengthdir_x(1, _facing_dir + 90);
            spriteCheckY = o35_Game.pY + lengthdir_y(2, _facing_dir);
            event_user(0);
            
            if (spriteCheckDraw != -1)
            {
                FLcrop = 8 * (FFsprite == -1);
                FLsprite = spriteCheckDraw;
            }
            else
            {
                spriteCheckX = o35_Game.pX + lengthdir_x(1, _facing_dir + 90);
                spriteCheckY = o35_Game.pY + lengthdir_y(1, _facing_dir);
                event_user(0);
                
                if (spriteCheckDraw != -1)
                    FLsprite = spriteCheckDraw;
                
                FLcrop = 24;
                spriteCheckX = o35_Game.pX + lengthdir_x(1, _facing_dir + 90);
                spriteCheckY = o35_Game.pY + lengthdir_y(3, _facing_dir);
                event_user(0);
                
                if (spriteCheckDraw != -1)
                    FLcrop = 24 + (8 * (FFsprite == -1));
                else
                    FLcrop = -24 - (8 * (FFsprite == -1));
            }
            
            spriteCheckX = o35_Game.pX + lengthdir_x(1, _facing_dir - 90);
            spriteCheckY = o35_Game.pY + lengthdir_y(2, _facing_dir);
            event_user(0);
            
            if (spriteCheckDraw != -1)
            {
                FRcrop = 8 * (FFsprite == -1);
                FRsprite = spriteCheckDraw;
            }
            else
            {
                spriteCheckX = o35_Game.pX + lengthdir_x(1, _facing_dir - 90);
                spriteCheckY = o35_Game.pY + lengthdir_y(1, _facing_dir);
                event_user(0);
                
                if (spriteCheckDraw != -1)
                    FRsprite = spriteCheckDraw;
                
                FRcrop = 24;
                spriteCheckX = o35_Game.pX + lengthdir_x(1, _facing_dir - 90);
                spriteCheckY = o35_Game.pY + lengthdir_y(3, _facing_dir);
                event_user(0);
                
                if (spriteCheckDraw != -1)
                    FRcrop = 24 + (8 * (FFsprite == -1));
                else
                    FRcrop = -24 - (8 * (FFsprite == -1));
            }
            
            break;
        
        case 0:
        case 180:
            spriteCheckX = o35_Game.pX + lengthdir_x(2, _facing_dir);
            spriteCheckY = o35_Game.pY + lengthdir_y(1, _facing_dir + 90);
            event_user(0);
            
            if (spriteCheckDraw != -1)
            {
                FLcrop = 8 * (FFsprite == -1);
                FLsprite = spriteCheckDraw;
            }
            else
            {
                spriteCheckX = o35_Game.pX + lengthdir_x(1, _facing_dir);
                spriteCheckY = o35_Game.pY + lengthdir_y(1, _facing_dir + 90);
                event_user(0);
                
                if (spriteCheckDraw != -1)
                    FLsprite = spriteCheckDraw;
                
                FLcrop = 24 + (8 * (FFsprite == -1));
                spriteCheckX = o35_Game.pX + lengthdir_x(3, _facing_dir);
                spriteCheckY = o35_Game.pY + lengthdir_y(1, _facing_dir + 90);
                event_user(0);
                
                if (spriteCheckDraw != -1)
                    FLcrop = 24 + (8 * (FFsprite == -1));
                else
                    FLcrop = -24 - (8 * (FFsprite == -1));
            }
            
            spriteCheckX = o35_Game.pX + lengthdir_x(2, _facing_dir);
            spriteCheckY = o35_Game.pY + lengthdir_y(1, _facing_dir - 90);
            event_user(0);
            
            if (spriteCheckDraw != -1)
            {
                FRcrop = 8 * (FFsprite == -1);
                FRsprite = spriteCheckDraw;
            }
            else
            {
                spriteCheckX = o35_Game.pX + lengthdir_x(1, _facing_dir);
                spriteCheckY = o35_Game.pY + lengthdir_y(1, _facing_dir - 90);
                event_user(0);
                
                if (spriteCheckDraw != -1)
                    FRsprite = spriteCheckDraw;
                
                spriteCheckX = o35_Game.pX + lengthdir_x(3, _facing_dir);
                spriteCheckY = o35_Game.pY + lengthdir_y(1, _facing_dir - 90);
                event_user(0);
                
                if (spriteCheckDraw != -1)
                    FRcrop = 24 + (8 * (FFsprite == -1));
                else
                    FRcrop = -24 - (8 * (FFsprite == -1));
            }
            
            break;
    }
}
