I = imread('Red_Rose.jpg');
imshow(I);
%% 

gray_image = rgb2gray(I);
imshow(gray_image);
%% 

single_thresh = graythresh(gray_image);
BW_graythresh = imbinarize(gray_image, single_thresh);

figure;
subplot(1,2,1);
imshow(gray_image);
title('Original Image');

subplot(1,2,2);
imshow(BW_graythresh);
title('Segmented Image');
%% 

[counts, x] = imhist(gray_image, 16);
global_thresh = otsuthresh(counts);
BW_otsuthresh = imbinarize(gray_image, global_thresh);

subplot(1,2,1);
imshow(gray_image);
title('Original Image');

subplot(1,2,2);
imshow(BW_otsuthresh);
title('Binary Segmented Image');
%% 

local_thresh = adaptthresh(gray_image, 0.4);
BW_adaptthresh = imbinarize(gray_image, local_thresh);

subplot(1,2,1);
imshow(gray_image);
title('Original Image');

subplot(1,2,2);
imshow(BW_adaptthresh);
title('Segmented binary Image');
%% 
