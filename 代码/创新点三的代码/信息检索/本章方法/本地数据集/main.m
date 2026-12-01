clear;clc;

% 原图
img = imread('G1.jpg');
img_1 = double(img(:,:,1));
key0 = input('请输入加密密钥：');
e_1 = encryption(img_1,key0);
img_2 = double(img(:,:,2));
e_2 = encryption(img_2,key0);
img_3 = double(img(:,:,3));
e_3 = encryption(img_3,key0);
% 合并
image = cat(3,img_1,img_2,img_3);
subplot(231);
imshow(uint8(image),[]);
title('原图');

% 密文图像
subplot(232);
e = cat(3,e_1,e_2,e_3);
imshow(uint8(e),[]);
title('密文图像');
% imwrite(uint8(e),'密文图像.jpg');

% 原始图像直方图
subplot(233)
bar(imhist(uint8(image)));
title('原始图像直方图');
axis([0 255 0 1200]);

% 正确解密图
key1 = input('请输入正确解密密钥：');
d_1 = decryption(e_1,key1);
d_2 = decryption(e_2,key1);
d_3 = decryption(e_3,key1);
d = cat(3,d_1,d_2,d_3);
subplot(234);
imshow(uint8(d),[]);
title('正确解密图像');

% 错误解密图
key2 = input('请输入错误解密密钥：');
d1_1 = decryption(e_1,key2);
d1_2 = decryption(e_2,key2);
d1_3 = decryption(e_3,key2);
d1 = cat(3,d1_1,d1_2,d1_3);
subplot(235);
imshow(uint8(d1),[]);
title('错误解密图像');

% 密文图像直方图
subplot(236)
bar(imhist(uint8(e)));
title('密文图像直方图');
axis([0 255 0 800]);