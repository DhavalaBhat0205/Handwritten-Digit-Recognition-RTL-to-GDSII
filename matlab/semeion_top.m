%Top Script to Train and Classify Handwritten Digits
clear; clc; close all;
disp('Starting ...');

%Load Data
data = load('semeion.data');
data = data(randperm(size(data, 1)), :); %Randomize data rows

traind = 1100; % Training set
testd = 493; % Testing set

hn1 = 16 ;%320; %Number of neurons in the first hidden layer

%Training function to get weights and biases
[w12,w23,b12,b23] = training(data,traind,hn1);

%Check training data accuracy
train_data = data(1:traind,:);
train_accuracy = inference(train_data,traind,w12,w23,b12,b23);
fprintf('Train Accuracy: %f %% \n',train_accuracy);

 %Check test data accuracy
 test_data = data((traind + (1:testd)),:);
 test_accuracy = inference(test_data,testd,w12,w23,b12,b23);
 fprintf('Test Accuracy: %f %% \n',test_accuracy);

 %Quantization of weights wf23
%  [rw23,cw23]=size(w23);
%  for i=1:rw23
%      for j=1:cw23
%          f23=w23(i,j);
%          
%          if (f23>= -0.015625 && f23<= 0.015625)
%              wc23(i,j)= 0;
%          elseif (f23>0.015625 && f23<= 0.046875)
%              wc23(i,j)= 0.03125;
%           elseif (f23>0.046875 && f23<= 0.09375)
%              wc23(i,j)= 0.0625;   
%           elseif (f23>0.09375 && f23<= 0.1875)
%              wc23(i,j)= 0.125;  
%           elseif (f23> 0.1875 && f23<=0.375)
%              wc23(i,j)= 0.25;   
%           elseif (f23>0.375)
%              wc23(i,j)= 0.5;   
%              
%              
%           elseif (f23>= -0.046875 && f23< -0.015625)
%              wc23(i,j)= -0.03125;  
%           elseif (f23>= -0.09375 && f23< -0.046875)
%              wc23(i,j)= -0.0625;
%           elseif (f23>= -0.1875 && f23< -0.09375)
%              wc23(i,j)= -0.125;
%           elseif (f23>= -0.375 && f23< -0.1875)
%              wc23(i,j)= -0.25;  
%           elseif (f23< -0.375)
%              wc23(i,j)= -0.5;  
%          end
%      end
%      
%  end
 
 

%converting weights and biases into fixed points
wf12 = sfi(w12,8,6);
wf23 = sfi(w23,8,6);
bf12 = sfi(b12,8,6);
bf23 = sfi(b23,8,6);







%check test data accuracy for fixed point
test_data = data((traind + (1:testd)),:);
test_accuracy_with_fp = inference(test_data,testd,wf12,wf23,bf12,bf23);
fprintf('Test Accuracy_with_fp: %f %% \n',test_accuracy_with_fp);

% %check test data accuracy for Quantized weights
% test_data = data((traind + (1:testd)),:);
% test_accuracy_with_Quantized_weights = inference(test_data,testd,wc12,wc23,bf12,bf23);
% fprintf('test_accuracy_with_Quantized_weights : %f %% \n',test_accuracy_with_Quantized_weights );

disp('Done!');

%reshaping/formating wf12 and wf23
% 
% wf12 = wf12' ; %transpose of matrix w12
% wf12 = reshape(wf12,[],1); %first 256 elements of wf12 corresponds to the first row of original wf12 without traspose 
% wf23 = wf23' ; %transpose of matrix w23
% wf23 = reshape(wf23,[],1); %first 256 elements of wf23 corresponds to the first row of original wf23 without traspose 

%converting fixed point weights into binary and storing the results
     
       writematrix(wf12.bin,'F:\lectures_recording\DVlSI\Project\wft12.txt'); 
       writematrix(wf23.bin,'F:\lectures_recording\DVlSI\Project\wft23.txt');
       writematrix(bf12.bin,'F:\lectures_recording\DVlSI\Project\bft12.txt');
       writematrix(bf23.bin,'F:\lectures_recording\DVlSI\Project\bft23.txt');
      % writematrix(demo_data,'F:\lectures_recording\DVlSI\Project\demo_data.data');
