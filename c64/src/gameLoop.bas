for lp = zr to lm
    get in$

    # save last head position
    lh=h
    # update position
    if in$=u$ then if di<>rw then di=ru
    if in$=d$ then if di<>ru then di=rw
    if in$=l$ then if di<>n1 then di=tr
    if in$=r$ then if di<>tr then di=n1
    if di=ru then h=h-rw
    if di=rw then h=h+rw
    if di=tr then h=h-n1
    if di=n1 then h=h+n1
    
    # update head pointer, set to 0 if at the end of the array
    hx=hx+n1
    if hx>899 then hx=0
    pa(hx)=h

    # check collision
    ov=m(h)
    # collision detected, set loop to max to end game
    if ov then lp = lm : goto gameLoopDone

    # add new food if non exist
    if fd = tr then gosub addNewFoodSub

    # no food collision
    if fd <> h then goto destroyFood
    # is food collition
    gw = tr
    fd = tr
    if mg then gosub nextMemoryFoodHandlerSub
    sc = sc + 10 + lv
    gosub playScoreSoundSub
    fc = fc + n1

    destroyFood:
    # remove heart if not collected in 100 loops, could be unreachable
    if lp < 100 then removeFoodDone
    m(fd) = 0
    poke ps + fd, em
    fd = tr
    if mg then gosub nextMemoryFoodHandlerSub
    removeFoodDone:

    # update head
    gosub drawHeadSub

    # skip tail if grow
    if gw then goto updateTailEnd
    # update tail
    poke ps + t, em
    m(t) = zr
    # update tail pointer, set to 0 if at the end of the array
    tx = tx + n1
    if tx > 899 then tx = 0
    t = pa(tx)
    updateTailEnd:

    if not gw then gameLoopDone
    gw = zr
    # update score
    x = n8 : y = zr : gosub locateCursorSub
    print "{rvon}"; sc; "{rvof}";

    # update level, add obstacle
    z = fc / 10
    if int(z) - z <> zr then goto gameLoopDone
    rn = int(rnd(.) * 918) + 41
    if m(rn) then goto gameLoopDone
    if rn = fd then goto gameLoopDone
    i = rn : gosub addBlockSub

    gameLoopDone:
next
