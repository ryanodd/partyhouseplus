function scrGetOkay(arg0)
{
    if (!instance_exists(oOkay))
    {
        instance_create_depth(0, 0, 0, oOkay);
        
        with (oOkay)
        {
            if (arg0 != "")
                str = scrStringManual(arg0, 0);
            else
                str = "";
        }
    }
    
    return oOkay.okay;
}
