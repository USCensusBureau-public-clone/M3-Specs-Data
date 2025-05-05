series{
  title = 'U14ATI - Textile Product Mills' 
  period = 12
  name = U14ATI
  file = 'put your file here'
  format = 'datevalue'
  span= (1997.jan,)
  modelspan=(2014.jan,)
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
		    tc2014.sep
		    tc2018.dec 
		    ao2019.aug
		    ao2021.feb )
                    
  savelog= ats
}

arima{model = (4,1,0)(0,1,1) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma=(s3x3 s3x5 s3x3 s3x3 s3x3 s3x3
              s3x5 s3x9 s3x5 s3x3 s3x3 s3x3)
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
