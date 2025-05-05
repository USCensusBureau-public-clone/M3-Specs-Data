series{
  title = 'U31DVS - Nonferrous Metal Foundries'
  period = 12
  name = U31DVS
  file = put your file here
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2010.jan,) 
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
                tc2014.jan
                ls2017.oct
                ls2010.may
                ls2012.jun
                tc2013.oct
                ao2020.mar
		    ao2020.apr
		    ao2020.may
		    ao2020.jun
		    ao2020.jul
)
                
  savelog= ats
}

arima{model = (2,1,0)(0,1,1) } 




estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= x11default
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
    span = (2020.DEC, )
    critical = 4.5
}



