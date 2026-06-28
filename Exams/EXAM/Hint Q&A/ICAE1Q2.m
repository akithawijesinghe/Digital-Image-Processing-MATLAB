Original_img = imread('melanoma.jpg');
gray_img = rgb2gray(Original_img);

sharpen_img = imsharpen(gray_img);
imshow(sharpen_img);
title('Sharpen Image');
%% 
average_fil = fspecial("average" , [3,3]);
average_img = imfilter(gray_img , average_fil);

median_img = medfilt2(gray_img , [9,9]);

figure;
subplot(1,3,1);
imshow(gray_img);
title('Original Gray Image');

subplot(1,3,2);
imshow(average_img);
title('Average Image');

subplot(1,3,3);
imshow(median_img);
title('median img');

%% 

noice_image = imnoise(gray_img , "salt & pepper" , 0.3);
figure;
imshow(noice_image);
title('Salt and Paper Image');
%% 
edge_Prewitt_img = edge(gray_img , "prewitt");
edge_Sobel_img = edge(gray_img , "sobel");
edge_Canny_img = edge(gray_img , "canny");

figure;
subplot(1,3,1);
imshow(edge_Prewitt_img);
title("prewitt");

subplot(1,3,2);
imshow(edge_Sobel_img);
title("sobel");

subplot(1,3,3);
imshow(edge_Canny_img);
title("canny");










