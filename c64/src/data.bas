# init Border Array Sub
initBorderArraySub:
    # top
    for i=0 to 40
        m(i)=-1
    next
    # sides
    gosub initBorderArraySidesSub
    # bottom
    for i=960 to 999
        m(i)=-1
    next
return

# init Border Array Sides Sub
initBorderArraySidesSub:
    # sides
    for i=79 to 959 step 40
        m(i)=-1:m(i+1)=-1
    next
return

# init Text Arrays Sub
initTextArraysSub:
    # starting countdown text
    s$(0)="{blk}ready "
    s$(1)=" set  "
    s$(2)=" go!  {brn}"
    # game over text
    e$(0)="{blk}**************"
    e$(1)="*            *"
    e$(2)="* game  over *"
    e$(3)="*            *"
    e$(4)="*            *"
    e$(5)="*            *"
    e$(6)="*            *"
    e$(7)="**************"
return

initColorsSub:
    for i = zr to 7
        cr(i) = i
    next
return

# music
data 5, 40, 10, 30, 5, 40, 10, 30, 5, 70, 60, 50, 30, 50, 40, 30
data 5, 40, 10, 30, 5, 40, 10, 30, 5, 30, 40, 50, 60, 70, 50, 30
data 5, 40, 10, 30, 5, 40, 10, 30, 20, 60, 20, 60, 70, 80, 0, 0
