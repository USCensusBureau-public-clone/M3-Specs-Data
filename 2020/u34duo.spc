
series{
  title = 'U34DUO - Communications Equip Mfg, Nondef'
  period = 12
  name = U34DUO
  file = add your own file
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2012.jan,)
  type=stock 
    comptype = add
  }
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( tdstock[28]
                ao2012.nov
                ls2013.feb
                ao2013.dec
                ls2017.feb )
                               
  savelog= ats
} 

arima{model = (3,1,0)(1,1,0) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= (s3x9 s3x5 s3x5 s3x5 s3x5 s3x5 s3x5 s3x5 s3x5 s3x3 s3x9 s3x3)
  sigmalim= (1.5 3.0)
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}

outlier{
    TYPES=(AO LS TC)
    SPAN=(2019.DEC,)
    CRITICAL= 4.0
    PRINT=FTS
    SAVE=FTS
}



