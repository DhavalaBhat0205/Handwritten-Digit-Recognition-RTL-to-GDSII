%Top Script to Train and Classify Handwritten Digits
clear; clc; close all;
disp('Starting ...');

%Load Data
data = load('semeion.data');
data = data(randperm(size(data, 1)), :); %Randomize data rows
data_demo = load('F:\lectures_recording\DVlSI\Project\demo_data.data');
data_demo = data_demo(randperm(size(data_demo, 1)), :); %Randomize data rows

traind = 1100; % Training set
testd = 10; % Testing set

hn1 = 16 ;%320; %Number of neurons in the first hidden layer

%Training function to get weights and biases
[w12,w23,b12,b23] = training(data,traind,hn1);

%Check training data accuracy
train_data = data(1:traind,:);
train_accuracy = inference(train_data,traind,w12,w23,b12,b23);
fprintf('Train Accuracy: %f %% \n',train_accuracy);

 %Check test data accuracy
 test_data = data_demo(1:testd,:);
 test_accuracy = inference_demo(test_data,testd,w12,w23,b12,b23);
 fprintf('Test Accuracy: %f %% \n',test_accuracy);


%converting weights and biases into fixed points
wf12 = sfi(w12,8,6);
wf23 = sfi(w23,8,6);
bf12 = sfi(b12,8,6);
bf23 = sfi(b23,8,6);

%check test data accuracy for fixed point
test_data = data_demo( 1:testd,:);
test_accuracy_with_fp = inference_demo(test_data,testd,wf12,wf23,bf12,bf23);
fprintf('Test Accuracy_with_fp: %f %% \n',test_accuracy_with_fp);

       
      %fileid = fopen('demo_image_data.txt','w');
      %fprintf(fileid,'%c',test_data);
       writematrix(test_data,'demo_image_data.txt'); 
     
disp('Done!');
