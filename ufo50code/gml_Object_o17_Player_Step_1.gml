if (type != global.g17_pType && instance_exists(o17__Game))
{
    type = global.g17_pType;
    
    if (type == 0)
    {
        sprShip = s17_p2ship;
        sprBankLeft = s17_p2shipBankLeft;
        sprBankRight = s17_p2shipBankRight;
        sprLtC = s17_p2shipLtC;
        sprRtC = s17_p2shipRtC;
        sprLeft = s17_p2shipLeft;
        sprRight = s17_p2shipRight;
    }
    else if (type == 1)
    {
        sprShip = s17_PlayerShip;
        sprBankLeft = s17_PlayerBankLeft;
        sprBankRight = s17_PlayerBankRight;
        sprLtC = s17_PlayerLtC;
        sprRtC = s17_PlayerRtC;
        sprLeft = s17_PlayerLeft;
        sprRight = s17_PlayerRight;
    }
    else if (type == 2)
    {
        sprShip = s17_p3ship;
        sprBankLeft = s17_p3shipBankLeft;
        sprBankRight = s17_p3shipBankRight;
        sprLtC = s17_p3shipLtC;
        sprRtC = s17_p3shipRtC;
        sprLeft = s17_p3shipLeft;
        sprRight = s17_p3shipRight;
    }
    
    sprite_index = sprShip;
}
