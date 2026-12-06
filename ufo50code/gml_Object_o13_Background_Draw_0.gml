if (!verify(o13_Game))
    exit;

var yShift = 0;

if (o13_Game.theme == o13_Game.THEME_TRAIN && o13_Game.trainSpeed > 0 && !o13_Game.freezeFrame)
{
    if ((o13_Game.timer % 32) == 0 && o13_Game.trainSpeed > 0 && !ending)
        yShift = -1;
    
    xFrontClouds += (o13_Game.trainSpeed / 90);
    xBackMountains += (o13_Game.trainSpeed / 18);
    xFrontMountains += (o13_Game.trainSpeed / 6);
    xTrainTracks += o13_Game.trainSpeed;
}

screenPos = camera_get_view_x(view_get_camera(0));
deltaScreen = screenPos - oldScreenPos;
xBackClouds += deltaScreen;
xFrontClouds += deltaScreen;
xBackMountains += deltaScreen;
xFrontMountains += deltaScreen;
xTrainTracks += deltaScreen;
oldScreenPos = camera_get_view_x(view_get_camera(0));

if (o13_Game.theme == o13_Game.THEME_TRAIN)
{
    while (xTrainTracks >= 95)
        xTrainTracks -= 96;
    
    while (xTrainTracks < 0)
        xTrainTracks += 96;
    
    for (var i = 0; i < 6; i++)
    {
        var sprite;
        
        if (!ending)
            sprite = s13_BGTrainTracks;
        else
            sprite = s13_BGFloorEnding;
        
        draw_sprite(sprite, 0, (camera_get_view_x(view_get_camera(0)) - xTrainTracks) + (96 * i), yShift + 256 + 16);
    }
}
else
{
    while (xTrainTracks >= 95)
        xTrainTracks -= 96;
    
    while (xTrainTracks < 0)
        xTrainTracks += 96;
    
    for (var i = 0; i < 6; i++)
        draw_sprite(s13_BGTownFloor, 0, (camera_get_view_x(view_get_camera(0)) - xTrainTracks) + (96 * i), yShift + 256 + 16);
}

while (xFrontMountains >= 127)
    xFrontMountains -= 128;

while (xFrontMountains < 0)
    xFrontMountains += 128;

for (var i = 0; i < 6; i++)
{
    var sprite;
    
    if (!ending)
        sprite = s13_BGFrontMountains;
    else
        sprite = s13_BGFrontMountainsEnding;
    
    draw_sprite(sprite, 0, (camera_get_view_x(view_get_camera(0)) - xFrontMountains) + (128 * i), 176);
}

while (xBackMountains >= 127)
    xBackMountains -= 128;

while (xBackMountains < 0)
    xBackMountains += 128;

for (var i = 0; i < 6; i++)
{
    var sprite;
    
    if (!ending)
        sprite = s13_BGBackMountains;
    else
        sprite = s13_BGBackMountainsEnding;
    
    draw_sprite(sprite, 0, (camera_get_view_x(view_get_camera(0)) - xBackMountains) + (128 * i), 128);
}

while (xFrontClouds >= 127)
    xFrontClouds -= 128;

while (xFrontClouds < 0)
    xFrontClouds += 128;

for (var i = 0; i < 6; i++)
{
    var sprite;
    
    if (!ending)
        sprite = s13_BGClouds;
    else
        sprite = s13_BGCloudsEnding;
    
    draw_sprite(sprite, 0, (camera_get_view_x(view_get_camera(0)) - xFrontClouds) + (128 * i), 0);
}
