# SERIES NOT ADJUSTED
series{   title=U32FTI
period=12
name=U32FTI
format='datevalue'
savelog=peaks}
spectrum{savelog=peaks}
transform{   function=log
             savelog=atr}
regression{   variables=
                   (ls1995.feb
                     ao2006.may
                     ao2007.dec)
#aictest=(td easter)
         savelog=ats}
arima{model=(0,1,2)(0,1,1)}
outlier{types=(AO LS TC) span=(2009.sep,) critical=4.0 print=fts save=fts}
estimate{maxiter=500 savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{   seasonalma=x11default
    sigmalim=(1.5 3.0)
    appendfcst=yes
    #savelog=(m1 m7 m8 m9 m10 m11 q q2 fd8)
    savelog=all   save=(d10 d11)
    print=default}
slidingspans{   outlier=keep
    savelog=percent
    print=(percent yypercent)}
history {  estimates=(sadj sadjchng fcst trend)
    target=final fixmdl=no
    fixreg=(outlier)
    save=(sar trr fcsterrors rot fch sfe)
    savelog=(aveabsrevsa aveabsrevchng)}