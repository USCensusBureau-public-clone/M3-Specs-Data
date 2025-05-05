series{
  title = 'U33LVS - Pump and Compressor Mfg'
  period = 12
  name = U33LVS
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  type=flow 
  modelspan=(2011.aug,) 
  comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = (td
               tc2011.oct
               ls2014.feb  
               tc2020.apr
               ls2016.jan
               ao2018.mar
               )

   savelog= ats
}


arima{model = (0,1,3) (1,1,0) } 




estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma = (s3x3 s3x3 s3x5 s3x5 s3x3 s3x5 s3x3 s3x5 s3x3 s3x9 s3x9 s3x3)
  sigmalim= (1.5 3.0)
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}


outlier{
    PRINT=FTS
    SAVE=FTS
    types = (AO LS TC)
    critical = 4.5
    span = (2021.dec, )
}






