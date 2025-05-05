series{
  title = 'U34CTI - Other Computer Peripheral Equip Mfg' 
  period = 12
  name = U34CTI
  file = put your file here
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2007.jan,) 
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
		    ls2013.mar
		    ls2014.jan
		    tc2014.mar
		    tc2019.dec )
                     
  savelog= ats
}

arima{model = (2,1,0) (0,1,1) } 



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
    critical = 4.0
}
