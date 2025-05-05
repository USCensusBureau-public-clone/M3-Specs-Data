series{
  title = 'U34ETI - Communications Equip Mfg - Defense'
  period = 12
  name = U34ETI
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
    types=(AO LS TC) 
    span=(2022.dec,) 
    critical=4.0 
    print=fts 
    save=fts
}
