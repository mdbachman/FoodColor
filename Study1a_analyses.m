%% 2.2.1 Food images with color are perceived as tastier but not healthier
taste_data = readtable('GreyScaleStudy_TasteRatings_Full.csv');
taste_dataset = dataset(taste_data.TasteRating,taste_data.ColorValue,taste_data.SubjectNumber);
taste_dataset.Properties.VarNames = {'tasteRate','Color','subnum'};

glme = fitglme(taste_dataset,'tasteRate ~ Color + (1|subnum)','Distribution','Normal','link','identity')
% Fixed effects coefficients (95% CIs):
%     Name                 Estimate    SE          tStat     DF       pValue       Lower       Upper  
%     '(Intercept)'          3.6921    0.070862    52.102    20062             0      3.5532      3.831
%     'Color'              0.073966    0.022179     3.335    20062    0.00085458    0.030494    0.11744


health_data = readtable('GreyScaleStudy_HealthRatings_Full.csv');
health_dataset = dataset(health_data.HealthRating,health_data.ColorValue,health_data.SubjectNumber);
health_dataset.Properties.VarNames = {'healthRate','Color','subnum'};

glme = fitglme(health_dataset,'healthRate ~ Color + (1|subnum)','Distribution','Normal','link','identity')
% Fixed effects coefficients (95% CIs):
%    Name                 Estimate    SE          tStat     DF       pValue      Lower         Upper   
%    '(Intercept)'         3.3731     0.044728    75.414    18290           0        3.2854      3.4608
%    'Color'              0.04282     0.024421    1.7534    18290    0.079544    -0.0050468    0.090686



%% 2.2.2. Color amplifies the positive and negative aspects of food
% attributes
tasteDiff_data = readtable('GreyScaleStudy_TasteDiff_Full.csv');
tasteDiff_dataset = dataset(tasteDiff_data.tasteRateDiff,tasteDiff_data.origTasteRate,tasteDiff_data.subnum);
tasteDiff_dataset.Properties.VarNames = {'tasteRateDiff','origTasteRate','subnum'};

glme = fitglme(tasteDiff_dataset,'tasteRateDiff ~ origTasteRate + (origTasteRate|subnum)','Distribution','Normal','link','identity')
% Fixed effects coefficients (95% CIs):
%     Name                   Estimate    SE          tStat      DF      pValue        Lower      Upper  
%     '(Intercept)'          -1.8716       0.1395    -13.416    8843    1.2084e-40     -2.145    -1.5981
%     'origTasteRate'        0.52617     0.036852     14.278    8843    9.6315e-46    0.45394    0.59841


healthDiff_data = readtable('GreyScaleStudy_HealthDiff_Full.csv');
healthDiff_dataset = dataset(healthDiff_data.healthRateDiff,healthDiff_data.origHealthRate,healthDiff_data.subnum);
healthDiff_dataset.Properties.VarNames = {'healthRateDiff','origHealthRate','subnum'};

glme = fitglme(healthDiff_dataset,'healthRateDiff ~ origHealthRate + (origHealthRate|subnum)','Distribution','Normal','link','identity')
% Fixed effects coefficients (95% CIs):
%     Name                    Estimate    SE          tStat      DF      pValue        Lower      Upper  
%     '(Intercept)'           -1.6456      0.11972    -13.746    7600    1.7337e-42    -1.8803    -1.4109
%     'origHealthRate'        0.49103     0.034065     14.414    7600    1.7169e-46    0.42426    0.55781


%% 2.2.3 Effects of color on liking ratings
liking_data = readtable('GreyScaleStudy_LikingRatings_Full.csv');
liking_dataset = dataset(liking_data.LikingRating,liking_data.ColorValue,liking_data.SubjectNumber);
liking_dataset.Properties.VarNames = {'likingRate','Color','subnum'};

glme = fitglme(liking_dataset,'likingRate ~ Color + (Color|subnum)','Distribution','Normal','link','identity')

%Fixed effects coefficients (95% CIs):
%    Name                 Estimate    SE          tStat     DF       pValue        Lower      Upper  
%    '(Intercept)'         3.2295      0.07904    40.859    23129             0     3.0746     3.3844
%    'Color'              0.27997     0.048634    5.7566    23129    8.6891e-09    0.18464    0.37529


likingDiff_data = readtable('GreyScaleStudy_LikingDiff_Full.csv');
likeDiff_dataset = dataset(likingDiff_data.likeRateDiff,likingDiff_data.origLikingRate,likingDiff_data.subnum);
likeDiff_dataset.Properties.VarNames = {'likeRateDiff','origLikingRate','subnum'};

glme = fitglme(likeDiff_dataset,'likeRateDiff ~ origLikingRate + (origLikingRate|subnum)','Distribution','Normal','link','identity')
% Fixed effects coefficients (95% CIs):
%     Name                    Estimate    SE          tStat      DF       pValue        Lower      Upper   
%     '(Intercept)'           -1.0566      0.10052    -10.511    11426    1.0119e-25    -1.2536    -0.85952
%     'origLikingRate'        0.36228     0.026778     13.529    11426    2.1896e-41    0.30979     0.41477

%% 2.2.4 Changes in liking ratings are explaiend by shifts in taste weighting
likingByAttr_data = readtable('GreyScaleStudy_LikingbyTasteandHealth.csv');
liking_attr_dataset = dataset(likingByAttr_data.likingRating,likingByAttr_data.color,likingByAttr_data.tasteRatingCentered,likingByAttr_data.healthRatingCentered,likingByAttr_data.SubNum);
liking_attr_dataset.Properties.VarNames = {'likingRate','Color','tasteCenter','healthCenter','subnum'};
glme = fitglme(liking_attr_dataset,'likingRate ~ tasteCenter * Color + healthCenter* Color + (tasteCenter * Color + healthCenter|subnum)','Distribution','Normal','link','identity')

% Fixed effects coefficients (95% CIs):
%     Name                        Estimate     SE          tStat      DF       pValue        Lower         Upper   
%     '(Intercept)'                  3.1103    0.066392     46.848    16084             0        2.9802      3.2405
%     'Color'                       0.22582    0.042777      5.279    16084    1.3155e-07       0.14197     0.30967
%     'tasteCenter'                  0.4506     0.03059      14.73    16084    8.5598e-49       0.39064     0.51056
%     'healthCenter'              -0.040507    0.013819    -2.9313    16084     0.0033803     -0.067593    -0.01342
%     'Color:tasteCenter'          0.053189    0.014496     3.6693    16084    0.00024396      0.024776    0.081602
%     'Color:healthCenter'         0.023902    0.011868      2.014    16084      0.044028    0.00063931    0.047165




