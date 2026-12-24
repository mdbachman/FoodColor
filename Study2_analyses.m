%% 3.2.1. Control trials show a bias for color images
sanityCheck_data = readtable('ChoiceStudy_SanityCheck.csv');
sanityCheck_dataset = dataset(sanityCheck_data.selectedLeft,sanityCheck_data.diffVal,sanityCheck_data.colorPlacement,sanityCheck_data.SubNum,sanityCheck_data.Gender);
sanityCheck_dataset.Properties.VarNames = {'selectedLeft','diffVal','colorPlacement','subNum','gender'};
glme = fitglme(sanityCheck_dataset,'selectedLeft ~ diffVal*colorPlacement+ (diffVal*colorPlacement|subNum)','Distribution','binomial','link','logit')
% Fixed effects coefficients (95% CIs):
%     Name                            Estimate      SE          tStat       DF      pValue        Lower        Upper   
%     '(Intercept)'                     0.010848     0.06937     0.15638    4150       0.87574     -0.12515     0.14685
%     'diffVal'                          0.72589    0.056598      12.825    4150    5.8914e-37      0.61493     0.83685
%     'colorPlacement'                   0.25302     0.10418      2.4286    4150      0.015198     0.048768     0.45727
%     'diffVal:colorPlacement'        -0.0059155    0.043233    -0.13683    4150       0.89117    -0.090676    0.078845

%% 3.2.2. Removing color changes choices in a preference dependent manner
full_data = readtable('ChoiceStudy_Full.csv');
full_dataset = dataset(full_data.SelectedColor,full_data.SharedLiking,full_data.SubNum,full_data.Gender);
full_dataset.Properties.VarNames = {'selectedColor','sharedLiking','subNum','gender'};
glme = fitglme(full_dataset,'selectedColor ~ sharedLiking + (sharedLiking |subNum)','Distribution','binomial','link','logit')
% Fixed effects coefficients (95% CIs):
 %   Name                  Estimate    SE          tStat      DF       pValue        Lower       Upper    
 %   '(Intercept)'         -0.11665    0.036309    -3.2127    15338     0.0013174    -0.18782    -0.045481
 %   'sharedLiking'        0.071087    0.011245     6.3217    15338    2.6586e-10    0.049045     0.093128
 
ColorChoicebyValue = readtable('ChoiceStudy_ColorChoicebyValue.csv');
[~,pval1,~,tstat] = ttest(ColorChoicebyValue.MeanColorChoice_Value1,.5)
[~,pval2,~,tstat] = ttest(ColorChoicebyValue.MeanColorChoice_Value2,.5)
[~,pval3,~,tstat] = ttest(ColorChoicebyValue.MeanColorChoice_Value3,.5)
[~,pval4,~,tstat] = ttest(ColorChoicebyValue.MeanColorChoice_Value4,.5)
[~,pval5,~,tstat] = ttest(ColorChoicebyValue.MeanColorChoice_Value5,.5)
[~,pval6,~,tstat] = ttest(ColorChoicebyValue.MeanColorChoice_Value6,.5)
 
 

%% 3.2.3. Changes in choices are driven by the weighting of taste
TasteHealthBetas_bySubject_data = readtable('ChoiceStudy_TasteHealthBetas_bySubject.csv');
[~,pval,~,tstat] = ttest(abs(TasteHealthBetas_bySubject_data.beta_tasteColor),abs(TasteHealthBetas_bySubject_data.beta_tasteGrey)) % 3.7784e-10, 7.7351
% pval =
% 
%    3.7784e-10
% 
% 
% tstat = 
% 
%   struct with fields:
% 
%     tstat: 7.7351
%        df: 51
%        sd: 0.0893
%        
[~,pval,~,tstat] = ttest(abs(TasteHealthBetas_bySubject_data.beta_healthColor),abs(TasteHealthBetas_bySubject_data.beta_healthGrey)) %0.2677, 1.1207

% pval =
% 
%     0.2677
% 
% 
% tstat = 
% 
%   struct with fields:
% 
%     tstat: 1.1207
%        df: 51
%        sd: 0.0884

%% 3.2.4. DDM results

% Analysis of the data
data1 = readtable('fc_testrModel_30k_10k_hDDM_20251105_0.csv'); 
data2 = readtable('fc_testrModel_30k_10k_hDDM_20251105_1.csv'); 
data3 = readtable('fc_testrModel_30k_10k_hDDM_20251105_2.csv'); 
data4 = readtable('fc_testrModel_30k_10k_hDDM_20251105_3.csv'); 

index = 111;
z  =           (data1.mean(index:index+51) + data2.mean(index:index+51) + data3.mean(index:index+51) + data4.mean(index:index+51))/4;

index = 219;
tasteC  =           (data1.mean(index:index+51) + data2.mean(index:index+51) + data3.mean(index:index+51) + data4.mean(index:index+51))/4;

index = 273;
tasteG  =           (data1.mean(index:index+51) + data2.mean(index:index+51) + data3.mean(index:index+51) + data4.mean(index:index+51))/4;

index = 327;
healthC  =           (data1.mean(index:index+51) + data2.mean(index:index+51) + data3.mean(index:index+51) + data4.mean(index:index+51))/4;

index = 381;
healthG  =           (data1.mean(index:index+51) + data2.mean(index:index+51) + data3.mean(index:index+51) + data4.mean(index:index+51))/4;

% Is the start bias sig towards color?
[~,pval,~,tstat] = ttest(z,.5) % 31.2963, p = 5.8530e-35

% Is it still a greater weight on taste and not health?
[~,pval,~,tstat] = ttest(abs(tasteC),abs(tasteG))%8.0782, 1.0965e-10  

[~,pval,~,tstat] = ttest(abs(healthC),abs(healthG))%0.1604, 0.8732

%% Exploratory analyses by gender
% Renamed variables so Male = -1, Female = 1. Removed other gender identities due to
% low n. 
sanityCheck_dataset.gender(sanityCheck_dataset.gender==1)=-1;
sanityCheck_dataset.gender(sanityCheck_dataset.gender==2)=1;
sanityCheck_dataset(find(sanityCheck_dataset.gender>2),:) = [];
full_dataset.gender(full_dataset.gender==1)=-1;
full_dataset.gender(full_dataset.gender==2)=1;
full_dataset(find(full_dataset.gender>2),:) = [];

TasteHealthBetas_bySubject_data.Gender(TasteHealthBetas_bySubject_data.Gender==1)=-1;
TasteHealthBetas_bySubject_data.Gender(TasteHealthBetas_bySubject_data.Gender==2)=1;
mIdx = find(TasteHealthBetas_bySubject_data.Gender==-1);
fIdx = find(TasteHealthBetas_bySubject_data.Gender==1);


glme = fitglme(sanityCheck_dataset,'selectedLeft ~ gender*diffVal*colorPlacement+ (diffVal*colorPlacement|subNum)','Distribution','binomial','link','logit')
%     Name                                   Estimate      SE          tStat        DF      pValue        Lower       Upper   
%     '(Intercept)'                          -0.0082366     0.09079    -0.090721    3906       0.92772    -0.18624     0.16976
%     'diffVal'                                 0.76862    0.072391       10.618    3906    5.5589e-26      0.6267     0.91055
%     'colorPlacement'                          0.30672     0.13434       2.2831    3906      0.022475    0.043336     0.57011
%     'gender'                                 0.055966     0.09079      0.61643    3906       0.53765    -0.12203     0.23397
%     'diffVal:colorPlacement'               -0.0042538     0.05866    -0.072515    3906        0.9422    -0.11926     0.11075
%     'diffVal:gender'                        -0.065872    0.072391     -0.90995    3906       0.36291     -0.2078    0.076056
%     'colorPlacement:gender'                  -0.13171     0.13434     -0.98043    3906       0.32694     -0.3951     0.13167
%     'diffVal:colorPlacement:gender'        -0.0036299     0.05866    -0.061881    3906       0.95066    -0.11864     0.11138
%     
glme = fitglme(full_dataset,'selectedColor ~ gender*sharedLiking + (sharedLiking |subNum)','Distribution','binomial','link','logit')
%     Name                         Estimate      SE          tStat       DF       pValue        Lower        Upper    
%     '(Intercept)'                  -0.12804    0.041937      -3.053    14472     0.0022695     -0.21024    -0.045833
%     'sharedLiking'                 0.071617    0.013209      5.4219    14472    5.9921e-08     0.045726     0.097508
%     'gender'                       0.021422    0.041937     0.51081    14472       0.60949     -0.06078      0.10362
%     'sharedLiking:gender'        -0.0069078    0.013209    -0.52297    14472         0.601    -0.032799     0.018983


[~,pval,~,tstat] = ttest2( ...
    abs(TasteHealthBetas_bySubject_data.beta_tasteColor(mIdx)) - abs(TasteHealthBetas_bySubject_data.beta_tasteGrey(mIdx)), ...
    abs(TasteHealthBetas_bySubject_data.beta_tasteColor(fIdx)) - abs(TasteHealthBetas_bySubject_data.beta_tasteGrey(fIdx)))

% pval =
% 
%     0.7589
% 
% 
% tstat = 
% 
%   struct with fields:
% 
%     tstat: 0.3087
%        df: 47
%        sd: 0.0866

[~,pval,~,tstat] = ttest2( ...
    abs(TasteHealthBetas_bySubject_data.beta_healthColor(mIdx)) - abs(TasteHealthBetas_bySubject_data.beta_healthGrey(mIdx)), ...
    abs(TasteHealthBetas_bySubject_data.beta_healthColor(fIdx)) - abs(TasteHealthBetas_bySubject_data.beta_healthGrey(fIdx)))

% pval =
% 
%     0.5516
% 
% 
% tstat = 
% 
%   struct with fields:
% 
%     tstat: 0.5997
%        df: 47
%        sd: 0.0901


[~,pval,~,tstat] = ttest2(z(mIdx),z(fIdx))
% pval =
% 
%     0.0972
% 
% 
% tstat = 
% 
%   struct with fields:
% 
%     tstat: -1.6925
%        df: 47
%        sd: 0.0063
%        
% Is it still a greater weight on taste and not health?
[~,pval,~,tstat] = ttest2((abs(tasteC(mIdx))-abs(tasteG(mIdx))), ...
    (abs(tasteC(fIdx))-abs(tasteG(fIdx))))%
% 
% pval =
% 
%     0.8717
% 
% 
% tstat = 
% 
%   struct with fields:
% 
%     tstat: 0.1624
%        df: 47
%        sd: 0.0442

[~,pval,~,tstat] = ttest2((abs(healthC(mIdx))-abs(healthG(mIdx))), ...
    (abs(healthC(fIdx))-abs(healthG(fIdx))))

% pval =
% 
%     0.0929
% 
% 
% tstat = 
% 
%   struct with fields:
% 
%     tstat: 1.7154
%        df: 47
%        sd: 0.0279
