series{
  title = 'U34IVS - Search and Navigation Equip Mfg, Nondefense' 
  period = 12
  name = U34IVS
  file = add your own file
  format = 'datevalue'
 span= (1997.jan,)
  modelspan=(2011.jan,) 
  type=flow 
    comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( td 
                 tc2013.mar 
                 ao2016.nov
                 ao2012.jul
 )               
   savelog= ats
}

  arima{model = (3,1,0)(0,1,1) } 




estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= s3x5
  sigmalim= (1.5 2.5)
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}




outlier{
    TYPES=(AO LS TC)
    SPAN=(2019.DEC,)
    CRITICAL= 4.5
    PRINT=FTS
    SAVE=FTS
}



