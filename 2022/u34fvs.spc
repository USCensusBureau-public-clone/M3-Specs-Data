series{
  title = 'U34FVS - Audio and Video Equip Mfg'
  period = 12
  name = U34FVS
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2012.jan,) 
  type=flow 
  comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( 
                    ao2013.jun
                    ao2015.mar
                    ls2015.jun
                    ao2018.dec
              )

   savelog= ats
}


arima{model = (3,1,0)(1,1,0) } 






estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= (s3x5 s3x5 s3x5 s3x5 s3x9 s3x5 s3x9 s3x5 s3x3 s3x3 s3x3 s3x3)
  sigmalim= (1.8 3.0)
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}


outlier{
    TYPES= (AO LS TC)
    CRITICAL= 4.5
    PRINT=FTS
    SAVE=FTS
    span = (2021.dec, )
}


