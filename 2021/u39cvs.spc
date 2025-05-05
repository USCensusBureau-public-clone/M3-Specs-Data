series{
  title = 'U39CVS - Office Supplies (Except Paper)'
  period = 12
  name = U39CVS
  file = put your file here
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2011.jun,) 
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
                ao2016.jun
                ao2011.sep
                ao2011.dec
                ao2014.dec
                ls2019.jun
               )
                
     savelog= ats

}


arima{model = (3,1,0)(0,1,1)} 




estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= (s3x3 s3x3 s3x3 s3x9 s3x3 s3x3 s3x3 s3x3 s3x3 s3x3 s3x3 s3x3)
  sigmalim= (2.0 3.0)
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}


outlier{
    TYPES= (AO LS TC)
    PRINT=FTS
    SAVE=FTS
    span = (2020.DEC, )
    critical = 4.5
}




