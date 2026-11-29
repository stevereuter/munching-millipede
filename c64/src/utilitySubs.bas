# draw Head Sub
drawHeadSub:
    poke pc+h,gr
    poke ps+h,mi+di
    poke ps+lh,mi
    m(h)=-1
return

# add New Food Sub
addNewFoodSub:
    rn = int(rnd(.) * 1000)
    if m(rn) then goto addNewFoodEnd
    fd = rn
    poke pc + fd, n2
    poke ps + fd, hr
    lp = zr
    addNewFoodEnd:
return

# write High Score Sub
writeHighScoreSub:
    x = 35 - len(str$(hs)) : y = 0 : gosub locateCursorSub
    print "{rvon}hi:"; hs; "{rvof}";
return

# add Block Sub
addBlockSub:
    m(rn) = tr
    poke ps + rn, bl
    poke pc + rn, br
return

# show Start Countdown Sub
showStartCountdownSub:
    # print the ready set go text
    x = 17 : y = 9
    for i=0 to 2
        for rn = 0 to 500 : next
        gosub locateCursorSub
        print s$(i);
    next i
    for i=376 to 382
        b=em
        if m(i) then b=bl
        poke ps+i,b
        poke pc+i, 9
    next
return

# create border
createGameLevelSub:
  x = 0 : y = 0
  gosub locateCursorSub
  print "{brn}{rvon}{$D1} score: 0                             {$D1} {rvof}";
  x = 39
  for y = 1 to 23
    gosub locateCursorSub
    print "{rvon}  {rvof}";
  next
  x = 0 : y = 24
  gosub locateCursorSub
  print "{rvon}{$D1}        the munching millipede        {rvof}";
  poke ps + 999, 209

  # create blocks
  for i=0 to lv*10
    rn=int(rnd(.)*918)+41
    if m(rn) then goto createBlockLoopDone
    poke ps+rn, bl
    m(rn)=-1
    createBlockLoopDone:
  next
return

# locate the cursor
locateCursorSub:
    poke 211, x : poke 214, y : sys sy
return
