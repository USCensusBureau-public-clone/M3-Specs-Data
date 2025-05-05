series{
  title='U36MUO - Ship and Boat Bldg, Def'
  name=U36MUO
  file='u36muo.dat'
  format='datevalue'
  modelspan=(2002.jan,)
  type=stock
}
spectrum{savelog=peaks}
transform{function=log savelog=atr}
regression{
  variables=(ao2002.jan
                tc2003.aug
                tc2004.dec
                ls2006.feb
                ls2006.jun
                tc2008.dec
                tc2008.sep
                ao2011.jan
                ao2012.jun
                tc2012.jul
                TC2012.DEC
                ls2014.mar
                ls2014.apr
                ls2015.sep
                ao2016.feb
                tc2016.dec)
  savelog=ats
}
arima{model=(3,1,0)(0,1,1)}
outlier{types=(AO LS TC) span=(2010.dec,) critical=4.0 print=fts save=fts}
estimate{maxiter=500 savelog=aicc}
check{print=all savelog=(lbq nrm)}
forecast{maxlead=24}
x11{
  seasonalma=x11default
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
