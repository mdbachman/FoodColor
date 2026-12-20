%% 2.2.1 Food images with color are perceived as tastier but not healthier
taste_data = readtable('SaturatedStudy_TasteRatings_Full.csv');
taste_dataset = dataset(taste_data.TasteRating,taste_data.ColorValue,taste_data.SubjectNumber);
taste_dataset.Properties.VarNames = {'tasteRate','Color','subnum'};

glme = fitglme(taste_dataset,'tasteRate ~ Color + (1|subnum)','Distribution','Normal','link','identity')
% Fixed effects coefficients (95% CIs):
%     Name                 Estimate      SE          tStat       DF       pValue    Lower        Upper   
%     '(Intercept)'            3.7402     0.07732      48.373    20398         0       3.5886      3.8917
%     'Color'              -0.0072551    0.020615    -0.35192    20398    0.7249    -0.047663    0.033153


health_data = readtable('SaturatedStudy_HealthRatings_Full.csv');
health_dataset = dataset(health_data.HealthRating,health_data.ColorValue,health_data.SubjectNumber);
health_dataset.Properties.VarNames = {'healthRate','Color','subnum'};

glme = fitglme(health_dataset,'healthRate ~ Color + (1|subnum)','Distribution','Normal','link','identity')
% Fixed effects coefficients (95% CIs):
%     Name                 Estimate     SE          tStat      DF       pValue     Lower        Upper   
%     '(Intercept)'           3.4374    0.042508     80.866    17522          0       3.3541      3.5207
%     'Color'              0.0049001    0.024227    0.20226    17522    0.83972    -0.042587    0.052387



%% 2.2.2. Color amplifies the positive and negative aspects of food
% attributes
tasteDiff_data = readtable('SaturatedStudy_TasteDiff_Full.csv');
tasteDiff_dataset = dataset(tasteDiff_data.tasteRateDiff,tasteDiff_data.origTasteRate,tasteDiff_data.subnum);
tasteDiff_dataset.Properties.VarNames = {'tasteRateDiff','origTasteRate','subnum'};

glme = fitglme(tasteDiff_dataset,'tasteRateDiff ~ origTasteRate + (origTasteRate|subnum)','Distribution','Normal','link','identity')
% Fixed effects coefficients (95% CIs):
%     Name                   Estimate    SE          tStat     DF      pValue        Lower      Upper  
%     '(Intercept)'          -1.7484      0.13215    -13.23    9243    1.3406e-39    -2.0074    -1.4893
%     'origTasteRate'        0.45875     0.031227    14.691    9243    2.5804e-48    0.39754    0.51996



healthDiff_data = readtable('SaturatedStudy_HealthDiff_Full.csv');
healthDiff_dataset = dataset(healthDiff_data.healthRateDiff,healthDiff_data.origHealthRate,healthDiff_data.subnum);
healthDiff_dataset.Properties.VarNames = {'healthRateDiff','origHealthRate','subnum'};

glme = fitglme(healthDiff_dataset,'healthRateDiff ~ origHealthRate + (origHealthRate|subnum)','Distribution','Normal','link','identity')
% Fixed effects coefficients (95% CIs):
%     Name                    Estimate    SE          tStat      DF      pValue        Lower      Upper  
%     '(Intercept)'           -1.4435      0.12331    -11.707    7324    2.2391e-31    -1.6853    -1.2018
%     'origHealthRate'        0.41517     0.032182     12.901    7324    1.1404e-37    0.35209    0.47826


%% 2.2.3 Effects of color on liking ratings
liking_data = readtable('SaturatedStudy_LikingRatings_Full.csv');
liking_dataset = dataset(liking_data.LikingRating,liking_data.ColorValue,liking_data.SubjectNumber);
liking_dataset.Properties.VarNames = {'likingRate','Color','subnum'};

glme = fitglme(liking_dataset,'likingRate ~ Color + (Color|subnum)','Distribution','Normal','link','identity')

%Fixed effects coefficients (95% CIs):
%     Name                 Estimate     SE          tStat      DF       pValue        Lower        Upper   
%     '(Intercept)'           3.1887    0.081842     38.961    22186    3.083e-321       3.0282      3.3491
%     'Color'              0.0076028    0.029878    0.25447    22186       0.79914    -0.050959    0.066165


likingDiff_data = readtable('SaturatedStudy_LikingDiff_Full.csv');
likeDiff_dataset = dataset(likingDiff_data.likeRateDiff,likingDiff_data.origLikingRate,likingDiff_data.subnum);
likeDiff_dataset.Properties.VarNames = {'likeRateDiff','origLikingRate','subnum'};

glme = fitglme(likeDiff_dataset,'likeRateDiff ~ origLikingRate + (origLikingRate|subnum)','Distribution','Normal','link','identity')
% Fixed effects coefficients (95% CIs):
%     Name                    Estimate    SE          tStat     DF       pValue        Lower      Upper   
%     '(Intercept)'           -1.0784      0.10164    -10.61    10813    3.5994e-26    -1.2777    -0.87918
%     'origLikingRate'        0.33677     0.027181     12.39    10813    5.1104e-35    0.28349     0.39005

%% 2.2.4 Changes in liking ratings are explaiend by shifts in taste weighting
likingByAttr_data = readtable('SaturatedStudy_LikingbyTasteandHealth.csv');
liking_attr_dataset = dataset(likingByAttr_data.likingRating,likingByAttr_data.color,likingByAttr_data.tasteRatingCentered,likingByAttr_data.healthRatingCentered,likingByAttr_data.SubNum);
liking_attr_dataset.Properties.VarNames = {'likingRate','Color','tasteCenter','healthCenter','subnum'};
glme = fitglme(liking_attr_dataset,'likingRate ~ tasteCenter * Color + healthCenter* Color + (tasteCenter+ healthCenter * Color |subnum)','Distribution','Normal','link','identity')

% Fixed effects coefficients (95% CIs):
%     Name                        Estimate     SE          tStat      DF       pValue        Lower        Upper   
%     '(Intercept)'                  3.0992    0.070043     44.246    15665             0       2.9619      3.2365
%     'Color'                     0.0051541    0.030382    0.16965    15665       0.86529    -0.054397    0.064705
%     'tasteCenter'                 0.52148    0.029793     17.504    15665    5.9665e-68      0.46308     0.57988
%     'healthCenter'               0.044476    0.018578     2.3941    15665      0.016675    0.0080617    0.080891
%     'Color:tasteCenter'         0.0094743    0.012007    0.78909    15665       0.43007     -0.01406    0.033009
%     'Color:healthCenter'        0.0047946    0.011756    0.40784    15665        0.6834    -0.018249    0.027838





