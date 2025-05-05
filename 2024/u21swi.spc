series{
  title = 'U21SWI - Wood Products'
  period = 12
  name = U21SWI
  file = ' put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2015.jan,) 
  type=stock 
}
spectrum{savelog=peaks qcheck=yes} 
transform{
  function = log
  savelog= atr
}

regression{
  variables = ( seasonal 
                tdstock[28]
                tc2015.may
                ls2016.nov 
                ls2019.sep
                ao2019.dec
		    ls2020.jul
                TC2021.DEC
                LS2023.JAN
 )
                

  savelog= ats
}

arima{model = (0,1,3) } 


outlier{
    TYPES=(AO LS TC)
    PRINT=FTS
    SAVE=FTS
    span = ( 2023.DEC, )
}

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




