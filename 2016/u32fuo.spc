series{
  title='U32FUO - Small Arms and Ordnance Mfg, Def'
  name=U32FUO
  file='u32fuo.dat'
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
  variables=(
                ao1998.mar
                ls1998.jun
                tc1999.dec
                ls2000.dec
                tc2001.sep
                tc2002.jan
                ao2004.nov
                tc2006.aug
                ls2007.dec
                ao2008.jan
                TC2008.DEC
                ls2013.jan
                ao2013.dec
                ls2014.feb)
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
