

% Image Segmentation Using MATLAB
% Author: Ileena Bhattacharya

clc;
clear;
close all;

%% Load Image
img = imread('img.jpg');

% Convert RGB image to grayscale
if size(img, 3) == 3
    gray = rgb2gray(img);
else
    gray = img;
end

%% 1. Global Thresholding
T = 127;
bw_global = gray > T;

figure;
imshow(bw_global);
title('Global Thresholding');

%% 2. Otsu Thresholding
level = graythresh(gray);
bw_otsu = imbinarize(gray, level);

figure;
imshow(bw_otsu);
title('Otsu Thresholding');

%% 3. Adaptive Thresholding
adaptive_threshold = adaptthresh(gray, 0.5);
bw_adaptive = imbinarize(gray, adaptive_threshold);

figure;
imshow(bw_adaptive);
title('Adaptive Thresholding');

%% 4. Image Histogram
figure;
imhist(gray);
title('Image Histogram');

%% 5. Histogram Equalization
eq_img = histeq(gray);

figure;
imshow(eq_img);
title('Histogram Equalization');

%% 6. Otsu After Histogram Equalization
bw_eq_otsu = imbinarize(eq_img, graythresh(eq_img));

figure;
imshow(bw_eq_otsu);
title('Otsu After Histogram Equalization');

%% 7. Comparison
figure;

subplot(2,3,1);
imshow(gray);
title('Original');

subplot(2,3,2);
imhist(gray);
title('Histogram');

subplot(2,3,3);
imshow(bw_global);
title('Global Thresholding');

subplot(2,3,4);
imshow(bw_otsu);
title('Otsu');

subplot(2,3,5);
imshow(bw_adaptive);
title('Adaptive');

subplot(2,3,6);
imshow(bw_eq_otsu);
title('Otsu After Equalization');
