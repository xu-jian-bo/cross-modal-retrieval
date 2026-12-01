% 原始图像
img = imread('test.jpg');

% 密钥
key0 = [1 2 3 4];
img_1 = double(img(:,:,1));
e_1 = encryption(img_1,key0);
img_2 = double(img(:,:,2));
e_2 = encryption(img_2,key0);
img_3 = double(img(:,:,3));
e_3 = encryption(img_3,key0);

% 微变密钥
key1 = [1 2 3 4.00001];
img_1 = double(img(:,:,1));
e_11 = encryption(img_1,key1);
img_2 = double(img(:,:,2));
e_22 = encryption(img_2,key1);
img_3 = double(img(:,:,3));
e_33 = encryption(img_3,key1);

% 密钥雪崩效应
imshow(uint8(img_1),'Border','tight');
%title('R分量的原始图像');
imshow(uint8(e_1),'Border','tight');
%title('R分量的密文图像');
imshow(uint8(e_11),'Border','tight');
%title('R分量微变密钥的密文图像');
imshow(uint8(abs(e_1-e_11)),'Border','tight');
%title('R分量的密钥雪崩效应');

imshow(uint8(img_2),'Border','tight');
%title('G分量的原始图像');
imshow(uint8(e_2),'Border','tight');
%title('G分量的密文图像');
imshow(uint8(e_22),'Border','tight');
%title('G分量微变密钥的密文图像');
imshow(uint8(abs(e_2-e_22)),'Border','tight');
%title('G分量的密钥雪崩效应');

imshow(uint8(img_3),'Border','tight');
%title('B分量的原始图像');
imshow(uint8(e_3),'Border','tight');
%title('B分量的密文图像');
imshow(uint8(e_33),'Border','tight');
%title('B分量微变密钥的密文图像');
imshow(uint8(abs(e_3-e_33)),'Border','tight');
%title('B分量的密钥雪崩效应');