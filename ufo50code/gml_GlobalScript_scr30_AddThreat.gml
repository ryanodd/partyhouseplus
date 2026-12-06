function scr30_AddThreat(arg0, arg1)
{
    var thr = instance_create(-32, -32, o30_Threat);
    
    if (verify(thr))
    {
        thr.type = arg0;
        thr.amt = arg1;
    }
    
    ds_list_add(threatPool, thr);
}
