series{
  title='U36ITI - Aircraft Engine and Parts Mfg, Defense'
  name=U36ITI
  file='u36iti.dat'
  format='datevalue'
  modelspan=(1999.jan,)
  type=stock
}
spectrum{savelog=peaks}
transform{
  function=log
  savelog=atr
}
regression{
  variables=(seasonal
                tdstock[28]
                ao1999.feb
                ao1999.jun
                tc1999.oct
                tc2000.mar
                tc2000.jun
                ao2000.jul
                ls2001.mar
                ls2001.dec
                ls2001.apr
                ls2002.mar
                ls2002.jun
                ls2003.feb)
  savelog=ats
}
arima{model=(0,1,2)}
outlier{types=(AO LS TC) span=(2014.dec,) critical=4.0 print=fts save=fts}
estimate{maxiter=500 print=default savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=s3x5
  sigmalim=(1.5 3.0)
  appendfcst=yes
  savelog=all
  save=(d11 d16)
  print=default
}
slidingspans{
  outlier=keep
  savelog=percent
  print=(percent yypercent)
}
history {
  estimates=(sadj sadjchng fcst trend)
  target=final
  fixmdl=no
  save=(sar trr fcsterrors rot fch sfe)
  savelog=(aveabsrevsa aveabsrevchng)
}
