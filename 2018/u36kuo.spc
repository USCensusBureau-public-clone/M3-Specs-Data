# SERIES NOT ADJUSTED  
series{   
  title = U36KUO
  period = 12 
  name = U36KUO 
  file = 'u36kuo.dat' 
  format = 'datevalue'
  modelspan=(2002.jan,)
  type=stock  
}

spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}

regression{
  variables = ( tc2002.feb
                ls2003.may
                ls2003.dec
                ls2004.sep
                ao2006.aug
                ao2008.feb  )
 
 
  savelog= ats
}

arima{model = (0,1,1)(0,1,1) } 

outlier{types=(AO LS TC) span=(2017.dec,) critical=4.0 print=fts save=fts}

estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma=s3x5
  sigmalim= (1.5 3.0)
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  type=summary 
  print=default
}

slidingspans{
  outlier=keep
  savelog=percent
  print=(percent yypercent)
}


history {
  estimates = ( sadj sadjchng fcst trend )
  target = final
  fixmdl = no 
  fixreg = (outlier)
  save = ( sar trr fcsterrors rot fch sfe )
  savelog = ( aveabsrevsa aveabsrevchng ) }