series{
  title = 'U39AVS - Medical Equip and Supplies Mfg'
  period = 12
  name = U39AVS
  file = ' put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2015.jan,)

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
                ls2015.oct
                ls2016.jul
                ls2020.jun )
             

  savelog= ats
}

   
arima{model = (3,1,0)(0,1,1) }






estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= (s3x9 s3x5 s3x5 s3x5 s3x5 s3x9 s3x5 s3x9 s3x5 s3x5 s3x5 s3x5)
  sigmalim= (1.5 3.0)
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}


outlier{
    TYPES= (AO LS TC)
    PRINT=FTS
    SAVE=FTS
    critical = 4.0
    span = ( 2023.DEC, )
}


