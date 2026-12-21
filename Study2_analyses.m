%% 3.2.1. Control trials show a bias for color images
sanityCheck_data = readtable('ChoiceStudy_SanityCheck.csv');
sanityCheck_dataset = dataset(sanityCheck_data.selectedLeft,sanityCheck_data.diffVal,sanityCheck_data.colorPlacement,sanityCheck_data.SubNum);
sanityCheck_dataset.Properties.VarNames = {'selectedLeft','diffVal','colorPlacement','subNum'};
glme = fitglme(sanityCheck_dataset,'selectedLeft ~ diffVal*colorPlacement+ (diffVal*colorPlacement|subNum)','Distribution','binomial','link','logit')
% Fixed effects coefficients (95% CIs):
%     Name                            Estimate      SE          tStat       DF      pValue        Lower        Upper   
%     '(Intercept)'                     0.010848     0.06937     0.15638    4150       0.87574     -0.12515     0.14685
%     'diffVal'                          0.72589    0.056598      12.825    4150    5.8914e-37      0.61493     0.83685
%     'colorPlacement'                   0.25302     0.10418      2.4286    4150      0.015198     0.048768     0.45727
%     'diffVal:colorPlacement'        -0.0059155    0.043233    -0.13683    4150       0.89117    -0.090676    0.078845

%% 3.2.2. Removing color changes choices in a preference dependent manner
full_data = readtable('ChoiceStudy_Full.csv');
full_dataset = dataset(full_data.SelectedColor,full_data.SharedLiking,full_data.SubNum);
full_dataset.Properties.VarNames = {'selectedColor','sharedLiking','subNum'};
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

