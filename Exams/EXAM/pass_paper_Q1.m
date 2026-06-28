I = imread('flow.jpg');
imshow(I);
%% 

gray_image = rgb2gray(I);
imshow(gray_image)
%% 

sharpen_image = imsharpen(gray_image);
imshow(sharpen_image)
%% 

average_filter = fspecial("average", [3,3]);
average_image = imfilter(gray_image, average_filter);

median_image = medfilt2(gray_image, [9,9]);

subplot(1,3,1)
imshow(gray_image);

subplot(1,3,2)
imshow(average_image);

subplot(1,3,3)
imshow(median_image);
%% 

noise_image = imnoise(gray_image,"salt & pepper", 0.3);

subplot(1,2,1)
imshow(gray_image);

subplot(1,2,2)
imshow(noise_image);
%% 

edge_prewit = edge(gray_image, 'prewitt');
edge_sobel = edge(gray_image, "sobel");
edge_canny = edge(gray_image, 'canny');

subplot(1,3,1)
imshow(edge_prewit);

subplot(1,3,2)
imshow(edge_sobel);

subplot(1,3,3)
imshow(edge_canny);
%% 

% Amoung these three algorithm sobel oparator give the best edge detection
% algorithm because there are many edges detected + thick edges + less
% noise than canny & prewit oparators

% the canny oparator give the worst edge detection because there are more
% noise + more edges + thick edges
