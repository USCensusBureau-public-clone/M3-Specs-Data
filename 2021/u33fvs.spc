series{
  title = 'U33FVS - Vending, Laundry and Other Machinery'
  period = 12
  name = U33FVS
  file = put your file here
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2005.jan,) 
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
                ls2015.feb
                ao2020.apr
                ao2020.may
                ao2020.dec
              )

  savelog= ats
}


arima{model = (0,1,2) (1,1,0)} 




estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= s3x5 
  sigmalim= (1.5 3.0)
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}


outlier{
    TYPES= (AO LS TC)
    SPAN= (2020.DEC, )
    CRITICAL= 4.5
    PRINT=FTS
    SAVE=FTS
}



