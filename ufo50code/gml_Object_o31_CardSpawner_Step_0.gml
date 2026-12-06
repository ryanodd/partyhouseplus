t = ++t % 3;

if (t == 0)
{
    var xx = x + (scrIRandom(7) * 16);
    var yy = y + (scrIRandom(7) * 16);
    
    if (!position_meeting(xx + 8, yy + 8, o31_Card))
    {
        var _cardType = scrIRandom(4);
        var card = instance_create(xx, yy, o31_Card);
        
        with (card)
        {
            card.type = _cardType;
            card.image_index = _cardType;
            card.state = 1;
            card.t = -80;
        }
    }
    
    if (step++ >= 10)
        instance_destroy();
}
