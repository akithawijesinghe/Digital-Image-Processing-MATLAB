I = imread('flow.jpg');
imshow(I);
%% 

gray_image = rgb2gray(I);
imshow(gray_image)
%% 
% (a) Sharpen the original Image to emphasize the texture

sharpen_image = imsharpen(gray_image);
imshow(sharpen_image);
title('Sharpened Image');
%% 
% Create an average filter with the size of 3x3. 

average_filter = fspecial("average", [3,3]);
average_image = imfilter(gray_image, average_filter);

% Create a Median filter with dimensions of 9x9. 

median_image = medfilt2(gray_image, [9,9]);

% Show the original image and its filtered images together 
subplot(1,3,1);
imshow(gray_image);
title('Original');

subplot(1,3,2);
imshow(average_image);
title('Average Filter');

subplot(1,3,3);
imshow(median_image);
title('Median Filter');
%% 
% Add salt and pepper noise to the grayscale image and display the noised image.

noise_image = imnoise(gray_image,"salt & pepper", 0.3);

subplot(1,2,1);
imshow(gray_image);
title('Original');

subplot(1,2,2);
imshow(noise_image);
title('noised image');
%% 
% (d) Edge Detection

edge_prewit = edge(gray_image, 'prewitt');
edge_sobel = edge(gray_image, 'sobel');
edge_canny = edge(gray_image, 'canny');

subplot(1,3,1);
imshow(edge_prewit);
title('Prewitt');

subplot(1,3,2);
imshow(edge_sobel);
title('Sobel');

subplot(1,3,3);
imshow(edge_canny);
title('Canny');
%% 

% Among the three edge detection algorithms, Canny edge detector gives the
% best edge detection performance because it produces thin, continuous
% edges with less noise and better localization.

% Sobel operator provides moderate performance with thicker edges and
% better noise resistance than Prewitt.

% Prewitt operator gives the worst performance as it is more sensitive
% to noise and misses fine edge details.

