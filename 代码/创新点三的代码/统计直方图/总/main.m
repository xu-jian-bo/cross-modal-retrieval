clear;clc;

% 原图
img = imread('test.jpg');
img_1 = double(img(:,:,1));
key0 = [1 2 3 4];
e_1 = encryption(img_1,key0);
img_2 = double(img(:,:,2));
e_2 = encryption(img_2,key0);
img_3 = double(img(:,:,3));
e_3 = encryption(img_3,key0);
image = cat(3,img_1,img_2,img_3);%合并
imshow(uint8(image),'Border','tight');

% 原始图像直方图
bar(imhist(uint8(image)));
axis([0 255 0 1200]);
x = xlabel('灰度值');
y = ylabel('分布情况');
set(gca,'FontSize',22,'Fontname','Times New Roman');
set(x,'FontSize',24,'FontName','宋体');
set(y,'FontSize',24,'FontName','宋体');

% 密文图像
e = cat(3,e_1,e_2,e_3);
imshow(uint8(e),'Border','tight');

% 密文图像直方图
bar(imhist(uint8(e)));
axis([0 255 0 800]);
x = xlabel('灰度值');
y = ylabel('分布情况');
set(gca,'FontSize',22,'Fontname','Times New Roman');
set(x,'FontSize',24,'FontName','宋体');
set(y,'FontSize',24,'FontName','宋体');