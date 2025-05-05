series{
  title = 'U35SWI - Electrical Equip, Appliances, Components'
  period = 12
  name = U35SWI
  file = 'put your file here'
  format = 'datevalue'
 span= (1997.jan,)
 modelspan=(2013.jan,) 
  type=stock 
}
spectrum{savelog=peaks qcheck=yes} 
transform{
  function = log 
  savelog= atr
}
regression{
  variables = ( seasonal 
                TC2014.JUN 
                AO2014.SEP 
                ls2018.jan
                ao2021.jan 
                LS2023.JAN

)
               
  savelog= ats
}

arima{ model = (0,1,4) } 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= s3x3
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
