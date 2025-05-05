series{
  title = 'U24AVS - Petroleum Refineries'
  period = 12
  name = U24AVS
  file = put your file here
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
  variables = (
		ls2014.dec
            tc2016.jan
            ao2015.jan
            ao2020.mar
            ao2020.may
            tc2020.mar
            ls2016.dec
              )
               
                              
   savelog= ats
}


arima{model = (1,1,0)(0,1,1)   }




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



