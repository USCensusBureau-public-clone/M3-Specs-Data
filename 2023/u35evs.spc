series{
  title = 'U35EVS - Other Electrical Equip, Appliance Mfg'
  period = 12
  name = U35EVS
  file = 'put your file here'
 span= (1997.jan,)
 format = 'datevalue'
 modelspan=(2014.jan,)  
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
                ao2014.oct
                tc2016.feb
                tc2020.apr )
                 
     savelog= ats
}
  

arima{model = (0,1,3)(0,1,1) }


 



estimate{maxiter=500 print=default savelog=aicc} 

check{print=all savelog= (lbq nrm)}
forecast{maxlead = 24 } 
x11{
  seasonalma= (s3x5 s3x5 s3x9 s3x9 s3x5 s3x5 s3x5 s3x5 s3x5 s3x5 s3x5 s3x5)
  sigmalim= (1.5 3.0)
  appendfcst=yes
  savelog= all
  save=(d11 d16)
  print=default
}




outlier{
    types=(AO LS TC) 
    span=(2022.dec,) 
    critical= 4.5 
    print=fts 
    save=fts
}
