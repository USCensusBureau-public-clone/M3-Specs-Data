series{
  title = 'U33DUO - mining Oil and Gas Field Machinery Mfg'
  period = 12
  name = U33DUO
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2004.jan,)
  type=stock 
    comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( ao2005.sep
                ao2005.dec
                ls2008.apr
                ao2010.jun
                ls2010.jul )     
                                  
  savelog= ats
}

arima{model = (2,1,0)(1,1,0) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  print=default
    type = trend
}


outlier{
    TYPES=(AO LS TC)
    PRINT=FTS
    SAVE=FTS
    span = (2021.dec, )
    critical = 4.0
}



