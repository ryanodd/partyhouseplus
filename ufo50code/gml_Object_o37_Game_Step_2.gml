if (state == -1)
{
    exit;
}
else if (shakeCount > 0)
{
    shakeCount -= 1;
    set_yview(48 + rand(0, 3));
    exit;
}

threshX = 160;
threshY = 104;

if (verify(oPlayer))
{
    if (state == 0 && oPlayer.hp > 0)
    {
        if (oPlayer.x < (camera_get_view_x(view_get_camera(0)) + threshX))
            set_xview(oPlayer.x - threshX);
        
        if (oPlayer.x > ((camera_get_view_x(view_get_camera(0)) + 384) - threshX))
            set_xview((oPlayer.x - 384) + threshX);
        
        if (oPlayer.y < (camera_get_view_y(view_get_camera(0)) + threshY))
            set_yview(oPlayer.y - threshY);
        
        if (oPlayer.y > ((camera_get_view_y(view_get_camera(0)) + 216) - threshY))
            set_yview((oPlayer.y - 216) + threshY);
        
        if (camera_get_view_x(view_get_camera(0)) < areaX)
            set_xview(areaX);
        
        if (camera_get_view_x(view_get_camera(0)) > ((areaX + areaWidth) - screenWidth))
            set_xview((areaX + areaWidth) - screenWidth);
        
        if (camera_get_view_y(view_get_camera(0)) < areaY)
            set_yview(areaY);
        
        if (camera_get_view_y(view_get_camera(0)) > ((areaY + areaHeight) - screenHeight))
            set_yview((areaY + areaHeight) - screenHeight);
    }
    else if (state == 1 && currArea > -1)
    {
        scrollUp = false;
        scrollDown = false;
        scrollRight = false;
        scrollLeft = false;
        
        if (moveDir == 90 || moveDir == 270)
        {
            if (camera_get_view_x(view_get_camera(0)) < areaX)
                scrollRight = true;
            else if (camera_get_view_x(view_get_camera(0)) > areaX && oPlayer.x < (camera_get_view_x(view_get_camera(0)) + threshX))
                scrollLeft = true;
            else if (camera_get_view_x(view_get_camera(0)) > ((areaX + areaWidth) - screenWidth))
                scrollLeft = true;
            else if (oPlayer.x > ((camera_get_view_x(view_get_camera(0)) + 384) - threshX))
                scrollRight = true;
            
            if (camera_get_view_x(view_get_camera(0)) == areaX && oPlayer.x < (camera_get_view_x(view_get_camera(0)) + threshX))
            {
                scrollLeft = false;
                scrollRight = false;
            }
            
            if (camera_get_view_x(view_get_camera(0)) == ((areaX + areaWidth) - screenWidth) && oPlayer.x > ((camera_get_view_x(view_get_camera(0)) + 384) - threshX))
            {
                scrollLeft = false;
                scrollRight = false;
            }
            
            if (scrollRight && scrollLeft)
            {
            }
            else if (scrollRight)
            {
                if (camera_get_view_x(view_get_camera(0)) < ((areaX + areaWidth) - screenWidth - 3))
                    set_xview(camera_get_view_x(view_get_camera(0)) + 4);
                else
                    set_xview(camera_get_view_x(view_get_camera(0)) + 1);
            }
            else if (scrollLeft)
            {
                if (camera_get_view_x(view_get_camera(0)) > (areaX + 3))
                    set_xview(camera_get_view_x(view_get_camera(0)) - 4);
                else
                    set_xview(camera_get_view_x(view_get_camera(0)) - 1);
            }
        }
        else if (moveDir == 0 || moveDir == 180)
        {
            if (camera_get_view_y(view_get_camera(0)) < areaY)
                scrollDown = true;
            else if (camera_get_view_y(view_get_camera(0)) > areaY && oPlayer.y < (camera_get_view_y(view_get_camera(0)) + threshY))
                scrollUp = true;
            else if (camera_get_view_y(view_get_camera(0)) > ((areaY + areaHeight) - screenHeight))
                scrollUp = true;
            else if (oPlayer.y > ((camera_get_view_y(view_get_camera(0)) + 216) - threshY))
                scrollDown = true;
            
            if (camera_get_view_y(view_get_camera(0)) == areaY)
            {
                if (oPlayer.y < ((camera_get_view_y(view_get_camera(0)) + 216) - threshY))
                    scrollDown = false;
                
                scrollUp = false;
            }
            else if (camera_get_view_y(view_get_camera(0)) == ((areaY + areaHeight) - screenHeight))
            {
                scrollDown = false;
                
                if (oPlayer.y > (camera_get_view_y(view_get_camera(0)) + threshY))
                    scrollUp = false;
            }
            
            if (scrollUp && scrollDown)
            {
            }
            else if (scrollDown)
            {
                set_yview(camera_get_view_y(view_get_camera(0)) + 1);
            }
            else if (scrollUp)
            {
                set_yview(camera_get_view_y(view_get_camera(0)) - 1);
            }
        }
    }
}

set_view(floor(camera_get_view_x(view_get_camera(0))), floor(camera_get_view_y(view_get_camera(0))));

if (tDrops > dropsMax)
    tDrops = dropsMax;

if (tIngots > ingotsMax)
    tIngots = ingotsMax;

if (tScience > scienceMax)
    tScience = scienceMax;

if (tSilk > silkMax)
    tSilk = silkMax;

if (tMeat > meatMax)
    tMeat = meatMax;

if (tTokens > 9999)
    tTokens = 9999;

if (drops > dropsMax)
    drops = dropsMax;

if (ingots > ingotsMax)
    ingots = ingotsMax;

if (meat > meatMax)
    meat = meatMax;

if (silk > silkMax)
    silk = silkMax;

if (science > scienceMax)
    science = scienceMax;

event_user(0);

if (drawResourceCount > 0)
    drawResourceCount--;
