%% 2.2.1 Food images with color are perceived as tastier but not healthier
taste_data = readtable('SaturatedStudy_TasteRatings_Full.csv');
taste_dataset = dataset(taste_data.TasteRating,taste_data.ColorValue,taste_data.SubjectNumber,taste_data.Gender);
taste_dataset.Properties.VarNames = {'tasteRate','Color','subnum','gender'};

glme = fitglme(taste_dataset,'tasteRate ~ Color + (1|subnum)','Distribution','Normal','link','identity')
% Fixed effects coefficients (95% CIs):
%     Name                 Estimate      SE          tStat       DF       pValue    Lower        Upper   
%     '(Intercept)'            3.7402     0.07732      48.373    20398         0       3.5886      3.8917
%     'Color'              -0.0072551    0.020615    -0.35192    20398    0.7249    -0.047663    0.033153


health_data = readtable('SaturatedStudy_HealthRatings_Full.csv');
health_dataset = dataset(health_data.HealthRating,health_data.ColorValue,health_data.SubjectNumber,health_data.Gender);
health_dataset.Properties.VarNames = {'healthRate','Color','subnum','gender'};

glme = fitglme(health_dataset,'healthRate ~ Color + (1|subnum)','Distribution','Normal','link','identity')
% Fixed effects coefficients (95% CIs):
%     Name                 Estimate     SE          tStat      DF       pValue     Lower        Upper   
%     '(Intercept)'           3.4374    0.042508     80.866    17522          0       3.3541      3.5207
%     'Color'              0.0049001    0.024227    0.20226    17522    0.83972    -0.042587    0.052387



%% 2.2.2. Color amplifies the positive and negative aspects of food
% attributes
tasteDiff_data = readtable('SaturatedStudy_TasteDiff_Full.csv');
tasteDiff_dataset = dataset(tasteDiff_data.tasteRateDiff,tasteDiff_data.origTasteRate,tasteDiff_data.subnum,tasteDiff_data.Gender);
tasteDiff_dataset.Properties.VarNames = {'tasteRateDiff','origTasteRate','subnum','gender'};

glme = fitglme(tasteDiff_dataset,'tasteRateDiff ~ origTasteRate + (origTasteRate|subnum)','Distribution','Normal','link','identity')
% Fixed effects coefficients (95% CIs):
%     Name                   Estimate    SE          tStat     DF      pValue        Lower      Upper  
%     '(Intercept)'          -1.7484      0.13215    -13.23    9243    1.3406e-39    -2.0074    -1.4893
%     'origTasteRate'        0.45875     0.031227    14.691    9243    2.5804e-48    0.39754    0.51996



healthDiff_data = readtable('SaturatedStudy_HealthDiff_Full.csv');
healthDiff_dataset = dataset(healthDiff_data.healthRateDiff,healthDiff_data.origHealthRate,healthDiff_data.subnum,healthDiff_data.Gender);
healthDiff_dataset.Properties.VarNames = {'healthRateDiff','origHealthRate','subnum','gender'};

glme = fitglme(healthDiff_dataset,'healthRateDiff ~ origHealthRate + (origHealthRate|subnum)','Distribution','Normal','link','identity')
% Fixed effects coefficients (95% CIs):
%     Name                    Estimate    SE          tStat      DF      pValue        Lower      Upper  
%     '(Intercept)'           -1.4435      0.12331    -11.707    7324    2.2391e-31    -1.6853    -1.2018
%     'origHealthRate'        0.41517     0.032182     12.901    7324    1.1404e-37    0.35209    0.47826


%% 2.2.3 Effects of color on liking ratings
liking_data = readtable('SaturatedStudy_LikingRatings_Full.csv');
liking_dataset = dataset(liking_data.LikingRating,liking_data.ColorValue,liking_data.SubjectNumber,liking_data.Gender);
liking_dataset.Properties.VarNames = {'likingRate','Color','subnum','gender'};

glme = fitglme(liking_dataset,'likingRate ~ Color + (Color|subnum)','Distribution','Normal','link','identity')

%Fixed effects coefficients (95% CIs):
%     Name                 Estimate     SE          tStat      DF       pValue        Lower        Upper   
%     '(Intercept)'           3.1887    0.081842     38.961    22186    3.083e-321       3.0282      3.3491
%     'Color'              0.0076028    0.029878    0.25447    22186       0.79914    -0.050959    0.066165


likingDiff_data = readtable('SaturatedStudy_LikingDiff_Full.csv');
likeDiff_dataset = dataset(likingDiff_data.likeRateDiff,likingDiff_data.origLikingRate,likingDiff_data.subnum,likingDiff_data.Gender);
likeDiff_dataset.Properties.VarNames = {'likeRateDiff','origLikingRate','subnum','gender'};

glme = fitglme(likeDiff_dataset,'likeRateDiff ~ origLikingRate + (origLikingRate|subnum)','Distribution','Normal','link','identity')
% Fixed effects coefficients (95% CIs):
%     Name                    Estimate    SE          tStat     DF       pValue        Lower      Upper   
%     '(Intercept)'           -1.0784      0.10164    -10.61    10813    3.5994e-26    -1.2777    -0.87918
%     'origLikingRate'        0.33677     0.027181     12.39    10813    5.1104e-35    0.28349     0.39005

%% 2.2.4 Changes in liking ratings are explaiend by shifts in taste weighting
likingByAttr_data = readtable('SaturatedStudy_LikingbyTasteandHealth.csv');
liking_attr_dataset = dataset(likingByAttr_data.likingRating,likingByAttr_data.color,likingByAttr_data.tasteRatingCentered,likingByAttr_data.healthRatingCentered,likingByAttr_data.SubNum,likingByAttr_data.Gender);
liking_attr_dataset.Properties.VarNames = {'likingRate','Color','tasteCenter','healthCenter','subnum','gender'};
glme = fitglme(liking_attr_dataset,'likingRate ~ tasteCenter * Color + healthCenter* Color + (tasteCenter+ healthCenter * Color |subnum)','Distribution','Normal','link','identity')

% Fixed effects coefficients (95% CIs):
%     Name                        Estimate     SE          tStat      DF       pValue        Lower        Upper   
%     '(Intercept)'                  3.0992    0.070043     44.246    15665             0       2.9619      3.2365
%     'Color'                     0.0051541    0.030382    0.16965    15665       0.86529    -0.054397    0.064705
%     'tasteCenter'                 0.52148    0.029793     17.504    15665    5.9665e-68      0.46308     0.57988
%     'healthCenter'               0.044476    0.018578     2.3941    15665      0.016675    0.0080617    0.080891
%     'Color:tasteCenter'         0.0094743    0.012007    0.78909    15665       0.43007     -0.01406    0.033009
%     'Color:healthCenter'        0.0047946    0.011756    0.40784    15665        0.6834    -0.018249    0.027838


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

glme = fitglme(taste_dataset,'tasteRate ~ Color*gender + (1|subnum)','Distribution','Normal','link','identity')
%     Name                  Estimate      SE          tStat       DF       pValue      Lower        Upper   
%     '(Intercept)'             3.7755    0.078692      47.978    20396           0       3.6212      3.9297
%     'Color'               -0.0061745    0.021307    -0.28979    20396     0.77198    -0.047938    0.035589
%     'gender'                -0.13474    0.078692     -1.7122    20396    0.086866     -0.28898    0.019503
%     'Color:gender'        -0.0041322    0.021307    -0.19394    20396     0.84623    -0.045895    0.037631


glme = fitglme(health_dataset,'healthRate ~ Color*gender + (1|subnum)','Distribution','Normal','link','identity')
%     Name                  Estimate       SE          tStat        DF       pValue      Lower        Upper   
%     '(Intercept)'              3.4584    0.043696       79.147    17520           0       3.3728      3.5441
%     'Color'               -0.00063409    0.025542    -0.024825    17520     0.98019    -0.050699    0.049431
%     'gender'                  -0.0747    0.043696      -1.7095    17520    0.087372     -0.16035    0.010949
%     'Color:gender'            0.01769    0.025542      0.69257    17520     0.48859    -0.032375    0.067754

glme = fitglme(tasteDiff_dataset,'tasteRateDiff ~ origTasteRate*gender + (origTasteRate|subnum)','Distribution','Normal','link','identity')
%     Name                          Estimate     SE         tStat       DF      pValue        Lower        Upper   
%     '(Intercept)'                   -1.7818    0.13631     -13.071    9241    1.0583e-38       -2.049     -1.5146
%     'origTasteRate'                 0.46544    0.03226      14.428    9241    1.1069e-46      0.40221     0.52868
%     'gender'                        0.12651    0.13631     0.92806    9241        0.3534      -0.1407     0.39371
%     'origTasteRate:gender'        -0.025247    0.03226    -0.78261    9241       0.43388    -0.088482    0.037989
    
glme = fitglme(healthDiff_dataset,'healthRateDiff ~ origHealthRate*gender + (origHealthRate|subnum)','Distribution','Normal','link','identity')
%    Name                           Estimate    SE          tStat      DF      pValue        Lower        Upper   
%    '(Intercept)'                   -1.4909     0.12878    -11.577    7322    1.0008e-30      -1.7433     -1.2384
%    'origHealthRate'                0.42572    0.033654      12.65    7322    2.6847e-36      0.35975     0.49169
%    'gender'                         0.1547     0.12878     1.2012    7322        0.2297    -0.097755     0.40715
%    'origHealthRate:gender'        -0.03446    0.033654     -1.024    7322       0.30589     -0.10043    0.031512


glme = fitglme(liking_dataset,'likingRate ~ Color*gender + (Color|subnum)','Distribution','Normal','link','identity')
%     Name                  Estimate     SE          tStat       DF       pValue         Lower        Upper     
%     '(Intercept)'            3.2323    0.082833      39.021    22184    3.0632e-322       3.0699        3.3946
%     'Color'               0.0069431    0.030948     0.22435    22184        0.82249    -0.053717      0.067603
%     'gender'               -0.16645    0.082833     -2.0094    22184       0.044505     -0.32881    -0.0040871
%     'Color:gender'        0.0023861    0.030948    0.077102    22184        0.93854    -0.058274      0.063046

glme = fitglme(likeDiff_dataset,'likeRateDiff ~ origLikingRate*gender + (origLikingRate|subnum)','Distribution','Normal','link','identity')
%     Name                           Estimate     SE          tStat       DF       pValue        Lower        Upper   
%     '(Intercept)'                    -1.0611     0.10517      -10.09    10811    7.8333e-24      -1.2672    -0.85495
%     'origLikingRate'                 0.32698    0.027855      11.739    10811    1.2527e-31      0.27238     0.38158
%     'gender'                       -0.065768     0.10517    -0.62536    10811       0.53175     -0.27192     0.14038
%     'origLikingRate:gender'         0.037653    0.027855      1.3518    10811       0.17647    -0.016947    0.092254
    
glme = fitglme(liking_attr_dataset,'likingRate ~ gender*tasteCenter * Color + gender*healthCenter* Color + (tasteCenter+ healthCenter * Color |subnum)','Distribution','Normal','link','identity')
%     '(Intercept)'                           3.1109    0.072773       42.748    15659             0        2.9683      3.2535
%     'Color'                              0.0089393    0.032171      0.27787    15659       0.78111     -0.054119    0.071997
%     'tasteCenter'                          0.53168    0.031189       17.047    15659    1.4011e-64       0.47054     0.59281
%     'healthCenter'                        0.060013    0.018663       3.2155    15659     0.0013046       0.02343    0.096595
%     'gender'                             -0.053713    0.072773     -0.73808    15659       0.46047      -0.19636    0.088931
%     'Color:tasteCenter'                -0.00022838    0.013184    -0.017322    15659       0.98618     -0.026071    0.025614
%     'Color:healthCenter'                0.00023845     0.01262     0.018895    15659       0.98492     -0.024498    0.024975
%     'Color:gender'                       0.0030474    0.032171     0.094727    15659       0.92453     -0.060011    0.066105
%     'tasteCenter:gender'                 -0.033141    0.031189      -1.0626    15659       0.28798     -0.094274    0.027992
%     'healthCenter:gender'                -0.047712    0.018663      -2.5565    15659      0.010583     -0.084295    -0.01113
%     'Color:tasteCenter:gender'            0.022529    0.013184       1.7088    15659      0.087507    -0.0033133    0.048372
%     'Color:healthCenter:gender'           0.010329     0.01262      0.81852    15659       0.41307     -0.014407    0.035066
