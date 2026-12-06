if (tomatoNum < 2)
{
    var _tomatoFrame = 0;
    var _tomatoSprite;
    
    switch (tomatoNum)
    {
        case 0:
            _tomatoSprite = s03_Tomato1;
            xApart = 16;
            yApart = 0;
            break;
        
        case 1:
            _tomatoSprite = s03_Tomato2;
            xApart = 0;
            yApart = 16;
            
            if (image_index == 1)
                tomatoFrame = 2;
            
            break;
        
        default:
            _tomatoSprite = s03_VegPaprika;
            break;
    }
    
    var _flydir = scrChoose(-1, 1);
    
    if (verify(o03_Ufo))
        _flydir = sign(x - o03_Ufo.x);
    
    var _tomatoXspeed = 0.5 * _flydir;
    var _innerTomatoFrame, _outerTomatoFrame;
    
    if (tomatoNum == 0)
    {
        if (_flydir == 1)
        {
            _innerTomatoFrame = _tomatoFrame;
            _outerTomatoFrame = _tomatoFrame + 1;
        }
        else
        {
            _innerTomatoFrame = _tomatoFrame + 1;
            _outerTomatoFrame = _tomatoFrame;
        }
    }
    else
    {
        _innerTomatoFrame = _tomatoFrame;
        _outerTomatoFrame = _tomatoFrame + 1;
    }
    
    var mySon = instance_create(x, y, o03_Tomato);
    mySon.tomatoNum = tomatoNum + 1;
    mySon.xSpeed = _tomatoXspeed;
    mySon.sprite_index = _tomatoSprite;
    mySon.image_index = _innerTomatoFrame;
    mySon.stop = false;
    
    if (place_meeting(x + (xApart * _flydir), y + yApart, oBlockPar))
    {
        xApart = 0;
        yApart = 0;
    }
    
    mySon = instance_create(x + (xApart * _flydir), y + yApart, o03_Tomato);
    mySon.tomatoNum = tomatoNum + 1;
    mySon.xSpeed = _tomatoXspeed + (0.5 * _flydir);
    mySon.sprite_index = _tomatoSprite;
    mySon.image_index = _outerTomatoFrame;
    mySon.stop = false;
}
else if (instance_number(o03_Tomato) == 1)
{
    with (o03_Mas)
        ufoFuelUse = false;
    
    with (o03_Ufo)
        fuelUse = false;
    
    var _levelEnd = instance_create(x, y, o03_LevelEnd);
    _levelEnd.tDelay = 240;
}
