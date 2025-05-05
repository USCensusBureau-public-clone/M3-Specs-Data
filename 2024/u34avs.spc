series{
  title = 'U34AVS: Electronic Computers'
  period = 12
  name = U34AVS
  file = ' put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2007.jan,)
 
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
                ao2007.jul
                ls2010.may
                ls2010.dec
                tc2011.nov
                tc2012.jul
                ao2013.jul
                ao2014.jun
                ls2015.mar )
                
  savelog= ats
}

arima{model = (4,1,0)(1,1,0)} 






estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma = (s3x3 s3x5 s3x3 s3x5 s3x5 s3x3 s3x5 s3x5 s3x3 s3x3 s3x9 s3x5)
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







