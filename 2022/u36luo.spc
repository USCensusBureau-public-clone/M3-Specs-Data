series{ 
  title = U36LUO 
  period = 12 
  name = U36LUO 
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
  variables = ( ls2012.sep )
 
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



