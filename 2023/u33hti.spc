series{
  title = 'U33HTI - Ventilation, Heating, AC and Refrigeration Equip Mfg'
  period = 12
  name = U33HTI
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2004.jan,)
  type=stock  
    comptype = add
}
spectrum{savelog=peaks qcheck=yes}
transform{
  function = log
  savelog= atr
}
regression{
  variables = ( tdstock[31]
		    tc2010.feb      
		    ls2011.mar 
		    ao2017.apr
		    ls2020.jul )
    
  savelog= ats
}

arima{model = (4,1,0) (0,1,1) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= (s3x3 s3x9 s3x3 s3x3 s3x3 s3x3
		   s3x3 s3x3 s3x3 s3x5 s3x5 s3x3)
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
