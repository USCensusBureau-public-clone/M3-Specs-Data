series{
  title = 'U36JTI - MISSILE, SPACE VEHICLE AND PARTS MFG, DEFENSE' 
  period = 12
  name = U36JTI
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2007.jan,)
  type=stock  
    comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( ao2007.mar
                ao2008.jan
                ls2015.jun )

  savelog= ats
}

arima{model = (3,1,0) (0,1,1) } 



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
