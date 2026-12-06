var waldorf;

if (!verify(o21_Waldorf))
    exit;
else
    waldorf = o21_Waldorf.id;

if (waldorf.state == waldorf.LISTENING || waldorf.state == waldorf.READING || waldorf.state == waldorf.SHOPPING)
    exit;

if (!verify(o21_Game))
    exit;

if (o21_Game.windDirection != oldWind)
{
    oldWind = o21_Game.windDirection;
    
    if (o21_Game.windDirection != 0)
        dir = o21_Game.windDirection;
    else
        dir = scrChoose(-1, 1);
    
    event_user(0);
}

timer++;

if ((timer % spd) == 0)
    x += dir;

var leftB = camera_get_view_x(view_get_camera(0)) - 384;
var rightB = camera_get_view_x(view_get_camera(0)) + 768;

if (dir == -1)
{
    if (x < leftB)
    {
        x = rightB - (8 * scrIRandomRange(0, 24));
        event_user(0);
        y = 64 + (16 * scrIRandomRange(0, 24));
        image_index = scrChoose(0, 1, 2) + (o21_Game.bgTileSet * 3);
        
        if (o21_Game.psychedelicClouds)
            color = scrChoose(2, 3, 4, 7, 9, 12, 14);
        else
            color = false;
    }
    else if (x > rightB)
    {
        x = rightB - (8 * scrIRandomRange(0, 24));
        
        if (o21_Game.psychedelicClouds)
            color = scrChoose(2, 3, 4, 7, 9, 12, 14);
        else
            color = false;
    }
}
else if (dir == 1)
{
    if (x > rightB)
    {
        x = leftB + (8 * scrIRandomRange(0, 24));
        event_user(0);
        y = 64 + (16 * scrIRandomRange(0, 24));
        image_index = scrChoose(0, 1, 2) + (o21_Game.bgTileSet * 3);
        
        if (o21_Game.psychedelicClouds)
            color = scrChoose(2, 3, 4, 7, 9, 12, 14);
        else
            color = false;
    }
    else if (x < leftB)
    {
        x = leftB + (8 * scrIRandomRange(0, 24));
        
        if (o21_Game.psychedelicClouds)
            color = scrChoose(2, 3, 4, 7, 9, 12, 14);
        else
            color = false;
    }
}
