if (!ds_queue_empty(achQueue))
{
    achCurr = ds_queue_dequeue(achQueue);
    
    if (achCurr >= 0 && achCurr < global.ACH_TOTAL)
    {
        scrSwitchState(STATE_APPEAR);
    }
    else
    {
    }
}
