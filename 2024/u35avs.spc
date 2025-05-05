series{
  title = 'U35AVS - Electric Lighting Equip Mfg' 
  period = 12
  name = U35AVS
  file = ' put your file here'
  span= (1997.jan,)
  modelspan=(2014.jan,)

  format = 'datevalue' 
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
                ao2014.mar
                ls2020.apr )                       
            
   savelog= ats
}
 
  arima{model = (3,1,0) (1,1,0) } 






estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma = s3x5
  sigmalim= (1.5 3.0)
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}


outlier{
    TYPES= (AO LS TC) 
    CRITICAL= 4.0
    PRINT=FTS
    SAVE=FTS
    span = ( 2023.DEC, )
}


