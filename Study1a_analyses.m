%% 2.2.1 Food images with color are perceived as tastier but not healthier
taste_data = readtable('GreyScaleStudy_TasteRatings_Full.csv');
taste_dataset = dataset(taste_data.TasteRating,taste_data.ColorValue,taste_data.SubjectNumber,taste_data.Gender);
taste_dataset.Properties.VarNames = {'tasteRate','Color','subnum','gender'};

glme = fitglme(taste_dataset,'tasteRate ~ Color + (1|subnum)','Distribution','Normal','link','identity')
% Fixed effects coefficients (95% CIs):
%     Name                 Estimate    SE          tStat     DF       pValue       Lower       Upper  
%     '(Intercept)'          3.6921    0.070862    52.102    20062             0      3.5532      3.831
%     'Color'              0.073966    0.022179     3.335    20062    0.00085458    0.030494    0.11744


health_data = readtable('GreyScaleStudy_HealthRatings_Full.csv');
health_dataset = dataset(health_data.HealthRating,health_data.ColorValue,health_data.SubjectNumber,health_data.Gender);
health_dataset.Properties.VarNames = {'healthRate','Color','subnum','gender'};

glme = fitglme(health_dataset,'healthRate ~ Color + (1|subnum)','Distribution','Normal','link','identity')
% Fixed effects coefficients (95% CIs):
%    Name                 Estimate    SE          tStat     DF       pValue      Lower         Upper   
%    '(Intercept)'         3.3731     0.044728    75.414    18290           0        3.2854      3.4608
%    'Color'              0.04282     0.024421    1.7534    18290    0.079544    -0.0050468    0.090686



%% 2.2.2. Color amplifies the positive and negative aspects of food
% attributes
tasteDiff_data = readtable('GreyScaleStudy_TasteDiff_Full.csv');
tasteDiff_dataset = dataset(tasteDiff_data.tasteRateDiff,tasteDiff_data.origTasteRate,tasteDiff_data.subnum,tasteDiff_data.Gender);
tasteDiff_dataset.Properties.VarNames = {'tasteRateDiff','origTasteRate','subnum','gender'};

glme = fitglme(tasteDiff_dataset,'tasteRateDiff ~ origTasteRate + (origTasteRate|subnum)','Distribution','Normal','link','identity')
% Fixed effects coefficients (95% CIs):
%     Name                   Estimate    SE          tStat      DF      pValue        Lower      Upper  
%     '(Intercept)'          -1.8716       0.1395    -13.416    8843    1.2084e-40     -2.145    -1.5981
%     'origTasteRate'        0.52617     0.036852     14.278    8843    9.6315e-46    0.45394    0.59841


healthDiff_data = readtable('GreyScaleStudy_HealthDiff_Full.csv');
healthDiff_dataset = dataset(healthDiff_data.healthRateDiff,healthDiff_data.origHealthRate,healthDiff_data.subnum,healthDiff_data.Gender);
healthDiff_dataset.Properties.VarNames = {'healthRateDiff','origHealthRate','subnum','gender'};

glme = fitglme(healthDiff_dataset,'healthRateDiff ~ origHealthRate + (origHealthRate|subnum)','Distribution','Normal','link','identity')
% Fixed effects coefficients (95% CIs):
%     Name                    Estimate    SE          tStat      DF      pValue        Lower      Upper  
%     '(Intercept)'           -1.6456      0.11972    -13.746    7600    1.7337e-42    -1.8803    -1.4109
%     'origHealthRate'        0.49103     0.034065     14.414    7600    1.7169e-46    0.42426    0.55781


%% 2.2.3 Effects of color on liking ratings
liking_data = readtable('GreyScaleStudy_LikingRatings_Full.csv');
liking_dataset = dataset(liking_data.LikingRating,liking_data.ColorValue,liking_data.SubjectNumber,liking_data.Gender);
liking_dataset.Properties.VarNames = {'likingRate','Color','subnum','gender'};

glme = fitglme(liking_dataset,'likingRate ~ Color + (Color|subnum)','Distribution','Normal','link','identity')

%Fixed effects coefficients (95% CIs):
%    Name                 Estimate    SE          tStat     DF       pValue        Lower      Upper  
%    '(Intercept)'         3.2295      0.07904    40.859    23129             0     3.0746     3.3844
%    'Color'              0.27997     0.048634    5.7566    23129    8.6891e-09    0.18464    0.37529


likingDiff_data = readtable('GreyScaleStudy_LikingDiff_Full.csv');
likeDiff_dataset = dataset(likingDiff_data.likeRateDiff,likingDiff_data.origLikingRate,likingDiff_data.subnum,likingDiff_data.Gender);
likeDiff_dataset.Properties.VarNames = {'likeRateDiff','origLikingRate','subnum','gender'};

glme = fitglme(likeDiff_dataset,'likeRateDiff ~ origLikingRate + (origLikingRate|subnum)','Distribution','Normal','link','identity')
% Fixed effects coefficients (95% CIs):
%     Name                    Estimate    SE          tStat      DF       pValue        Lower      Upper   
%     '(Intercept)'           -1.0566      0.10052    -10.511    11426    1.0119e-25    -1.2536    -0.85952
%     'origLikingRate'        0.36228     0.026778     13.529    11426    2.1896e-41    0.30979     0.41477

%% 2.2.4 Changes in liking ratings are explaiend by shifts in taste weighting
likingByAttr_data = readtable('GreyScaleStudy_LikingbyTasteandHealth.csv');
liking_attr_dataset = dataset(likingByAttr_data.likingRating,likingByAttr_data.color,likingByAttr_data.tasteRatingCentered,likingByAttr_data.healthRatingCentered,likingByAttr_data.SubNum,likingByAttr_data.Gender);
liking_attr_dataset.Properties.VarNames = {'likingRate','Color','tasteCenter','healthCenter','subnum','gender'};
glme = fitglme(liking_attr_dataset,'likingRate ~ tasteCenter * Color + healthCenter* Color + (tasteCenter * Color + healthCenter|subnum)','Distribution','Normal','link','identity')

% Fixed effects coefficients (95% CIs):
%     Name                        Estimate     SE          tStat      DF       pValue        Lower         Upper   
%     '(Intercept)'                  3.1103    0.066392     46.848    16084             0        2.9802      3.2405
%     'Color'                       0.22582    0.042777      5.279    16084    1.3155e-07       0.14197     0.30967
%     'tasteCenter'                  0.4506     0.03059      14.73    16084    8.5598e-49       0.39064     0.51056
%     'healthCenter'              -0.040507    0.013819    -2.9313    16084     0.0033803     -0.067593    -0.01342
%     'Color:tasteCenter'          0.053189    0.014496     3.6693    16084    0.00024396      0.024776    0.081602
%     'Color:healthCenter'         0.023902    0.011868      2.014    16084      0.044028    0.00063931    0.047165

%% Exploratory analyses by gender
% Recoded Gender so that Male = -1, Female = 1. The one participant who reported "prefer not to
% say" is omitted from these analyses.
taste_dataset.gender(taste_dataset.gender==1)=-1;
taste_dataset.gender(taste_dataset.gender==2)=1;
health_dataset.gender(health_dataset.gender==1)=-1;
health_dataset.gender(health_dataset.gender==2)=1;
tasteDiff_dataset.gender(tasteDiff_dataset.gender==1)=-1;
tasteDiff_dataset.gender(tasteDiff_dataset.gender==2)=1;
healthDiff_dataset.gender(healthDiff_dataset.gender==1)=-1;
healthDiff_dataset.gender(healthDiff_dataset.gender==2)=1;
liking_dataset.gender(liking_dataset.gender==1)=-1;
liking_dataset.gender(liking_dataset.gender==2)=1;
likeDiff_dataset.gender(likeDiff_dataset.gender==1)=-1;
likeDiff_dataset.gender(likeDiff_dataset.gender==2)=1;
liking_attr_dataset.gender(liking_attr_dataset.gender==1)=-1;
liking_attr_dataset.gender(liking_attr_dataset.gender==2)=1;

taste_dataset(find(taste_dataset.gender==4),:) = [];
health_dataset(find(health_dataset.gender==4),:) = [];
tasteDiff_dataset(find(tasteDiff_dataset.gender==4),:) = [];
healthDiff_dataset(find(healthDiff_dataset.gender==4),:) = [];
liking_dataset(find(liking_dataset.gender==4),:) = [];
likeDiff_dataset(find(likeDiff_dataset.gender==4),:) = [];
liking_attr_dataset(find(liking_attr_dataset.gender==4),:) = [];

glme = fitglme(taste_dataset,'tasteRate ~ Color*gender + (1|subnum)','Distribution','Normal','link','identity')
%     Name                  Estimate     SE          tStat       DF       pValue       Lower       Upper   
%     '(Intercept)'            3.7463     0.08552      43.806    19794            0       3.5786      3.9139
%     'Color'                0.083386    0.026483      3.1487    19794    0.0016424     0.031478     0.13529
%     'gender'               -0.09015     0.08552     -1.0541    19794      0.29183     -0.25778    0.077476
%     'Color:gender'        -0.016689    0.026483    -0.63019    19794      0.52858    -0.068598    0.035219


glme = fitglme(health_dataset,'healthRate ~ Color*gender  + (1|subnum)','Distribution','Normal','link','identity')
%     Name                  Estimate     SE          tStat       DF      pValue     Lower       Upper  
%     '(Intercept)'            3.433    0.053599      64.05    18022           0        3.328       3.5381
%     'Color'               0.033159    0.030082     1.1023    18022     0.27036    -0.025806     0.092123
%     'gender'              -0.11004    0.053599    -2.0531    18022    0.040077      -0.2151    -0.004985
%     'Color:gender'        0.019596    0.030082    0.65142    18022     0.51478    -0.039368     0.078561
    
    
glme = fitglme(tasteDiff_dataset,'tasteRateDiff ~ origTasteRate*gender  + (origTasteRate|subnum)','Distribution','Normal','link','identity')
%     Name                          Estimate    SE         tStat       DF      pValue        Lower       Upper  
%     '(Intercept)'                    -1.866     0.16959     -11.003    8710    5.6683e-28      -2.1984     -1.5335
%     'origTasteRate'                 0.52548    0.044724       11.75    8710    1.2292e-31      0.43781     0.61315
%     'gender'                        -0.0345     0.16959    -0.20343    8710        0.8388     -0.36694     0.29794
%     'origTasteRate:gender'        0.0076948    0.044724     0.17205    8710        0.8634    -0.079974    0.095364
    
glme = fitglme(healthDiff_dataset,'healthRateDiff ~ origHealthRate*gender  + (origHealthRate|subnum)','Distribution','Normal','link','identity')
%     Name                           Estimate    SE         tStat       DF      pValue        Lower       Upper   
%     '(Intercept)'                    -1.6477    0.14773    -11.154    7467    1.1542e-28      -1.9373    -1.3581
%     'origHealthRate'                 0.48481    0.04179     11.601    7467    7.4668e-31      0.40289    0.56673
%     'gender'                       -0.019323    0.14773    -0.1308    7467       0.89593     -0.30891    0.27026
%     'origHealthRate:gender'         0.018162    0.04179    0.43461    7467       0.66386    -0.063757    0.10008


glme = fitglme(liking_dataset,'likingRate ~ Color*gender  + (Color|subnum)','Distribution','Normal','link','identity')
%     Name                  Estimate    SE         tStat      DF       pValue        Lower       Upper   
%     '(Intercept)'            3.2969    0.093921      35.103    22857    5.7575e-263      3.1128       3.481
%     'Color'                 0.31268    0.058872      5.3111    22857     1.0998e-07     0.19728     0.42807
%     'gender'              -0.092536    0.093921    -0.98525    22857        0.32451    -0.27663    0.091556
%     'Color:gender'        -0.052954    0.058872    -0.89946    22857        0.36841    -0.16835     0.06244
    
glme = fitglme(likeDiff_dataset,'likeRateDiff ~ origLikingRate*gender  + (origLikingRate|subnum)','Distribution','Normal','link','identity')
%     Name                           Estimate     SE         tStat      DF       pValue        Lower       Upper   
%     '(Intercept)'                  -1.1669      0.12118    -9.6297    11289    7.2676e-22      -1.4045      -0.9294
%     'origLikingRate'               0.39384     0.032163     12.245    11289    2.9408e-34      0.33079      0.45688
%     'gender'                       0.18488      0.12118     1.5256    11289       0.12713    -0.052659      0.42241
%     'origLikingRate:gender'        -0.0544     0.032163    -1.6914    11289      0.090787     -0.11745    0.0086444



glme = fitglme(liking_attr_dataset,'likingRate ~ gender*tasteCenter * Color + gender*healthCenter* Color + (tasteCenter * Color + healthCenter|subnum)','Distribution','Normal','link','identity')
%     '(Intercept)'                          3.1413    0.079566        39.48    15816             0       2.9853        3.2973
%     'Color'                               0.23873    0.052267       4.5675    15816    4.9719e-06      0.13628       0.34118
%     'tasteCenter'                         0.42538     0.03733       11.395    15816    5.7915e-30      0.35221       0.49855
%     'healthCenter'                      -0.016662    0.016657      -1.0003    15816       0.31718    -0.049312      0.015988
%     'gender'                             -0.03396    0.079566     -0.42682    15816       0.66952     -0.18992         0.122
%     'Color:tasteCenter'                  0.052935    0.018716       2.8283    15816     0.0046856     0.016249      0.089621
%     'Color:healthCenter'                 0.018348    0.015116       1.2138    15816       0.22484    -0.011281      0.047977
%     'Color:gender'                      -0.016425    0.052267     -0.31425    15816       0.75334     -0.11887      0.086024
%     'tasteCenter:gender'                 0.042527     0.03733       1.1392    15816       0.25463    -0.030644        0.1157
%     'healthCenter:gender'                -0.04133    0.016657      -2.4812    15816      0.013104     -0.07398    -0.0086801
%     'Color:tasteCenter:gender'         0.00017965    0.018716    0.0095986    15816       0.99234    -0.036506      0.036866
%     'Color:healthCenter:gender'         0.0083749    0.015116      0.55405    15816       0.57956    -0.021254      0.038004



