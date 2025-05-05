series{   
  title = U36KUO
  period = 12 
  name = U36KUO 
  file = 'put your file here' 
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2002.jan,)
  type=stock  
    comptype = add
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



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  type= trend 
  print=default
}

outlier{
    TYPES=(AO LS TC)
    PRINT=FTS
    SAVE=FTS
    span = (2021.dec, )
    critical = 4.0
}



