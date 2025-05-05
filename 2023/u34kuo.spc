series{
  title = 'U34KUO - Electromed, Measuring, Control Instr Mfg'
  period = 12
  name = U34KUO
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2015.jan,)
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
                ao2016.dec
                ao2017.aug )
                
  savelog= ats
}

arima{model = (1,1,0)(1,1,0) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= (s3x5 s3x5 s3x9 s3x5 s3x5 s3x5 s3x9 s3x9 s3x5 s3x9 s3x9 s3x9)
  sigmalim= (1.5 3.0)
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}




outlier{
    types=(AO LS TC) 
    span=(2022.dec,) 
    critical=4.0 
    print=fts 
    save=fts
}
