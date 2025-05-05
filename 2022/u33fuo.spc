series{
  title = 'U33FUO - Vending, Laundry and Other Machinery Mfg'
  period = 12
  name = U33FUO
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
  variables = ( tc2002.sep 
                ls2003.jun  
                ao2005.oct   
                ls2006.oct )                 
                  
  savelog= ats
}

arima{model = (3,1,0)(0,1,1) } 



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



