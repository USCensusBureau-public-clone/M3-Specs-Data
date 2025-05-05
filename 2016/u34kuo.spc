series{
  title='U34KUO - Electromed, Measuring, Control Instr Mfg'
  name=U34KUO
  file='u34kuo.dat'
  format='datevalue'
  modelspan=(1997.jan,)
  type=stock
}
spectrum{savelog=peaks}
transform{
  function=log
  savelog=atr
}
regression{
  variables=(tdstock[28]
                ao1997.sep
                ls1999.jun
                ao1999.sep
                ao2000.mar
                ls2000.oct
                tc2001.sep
                ao2002.oct
                ao2003.dec
                ls2004.mar
                ao2004.apr
                ls2005.mar
                ls2011.jun
                AO2013.MAR)
  savelog=ats
}
arima{model=(3,1,0)(0,1,1)}
outlier{types=(AO LS TC) print=fts}
estimate{maxiter=500 savelog=all}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=s3x5
  sigmalim=(1.5 3.0)
  appendfcst=yes
  savelog=all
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
  savelog=all
}
