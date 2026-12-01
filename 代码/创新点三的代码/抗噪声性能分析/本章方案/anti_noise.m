% 原始图像
img = imread('test.jpg');
imshow(uint8(img),'Border','tight');%——————————
% 第一分量
img_1 = double(img(:,:,1));
% 第二分量
img_2 = double(img(:,:,2));
% 第三分量
img_3 = double(img(:,:,3));
% 三维密文图像
key = [1 2 3 4];
e_1 = encryption(img_1, key);
e_2 = encryption(img_2, key);
e_3 = encryption(img_3, key);
e = cat(3,e_1,e_2,e_3);
imshow(uint8(e),'Border','tight');%——————————

% 给三维密文图像添加高斯噪声
e_g = imnoise(uint8(e), 'gaussian', 0, 0.01);
% 伴有高斯噪声的密文图像
imshow(uint8(e_g),'Border','tight');%——————————
e_g1 = double(e_g(:,:,1));
e_g2 = double(e_g(:,:,2));
e_g3 = double(e_g(:,:,3));
% 解密得到三维明文图像
d_g1 = decryption(double(e_g1), key);
d_g2 = decryption(double(e_g2), key);
d_g3 = decryption(double(e_g3), key);
d_g = cat(3,d_g1,d_g2,d_g3);
imshow(uint8(d_g),'Border','tight');%——————————

% 给三维密文图像添加泊松噪声
e_d = imnoise(uint8(e), 'poisson');
% 伴有泊松噪声的密文图像
imshow(uint8(e_d),'Border','tight');%——————————
e_d1 = double(e_d(:,:,1));
e_d2 = double(e_d(:,:,2));
e_d3 = double(e_d(:,:,3));
% 解密得到三维明文图像
d_d1 = decryption(double(e_d1), key);
d_d2 = decryption(double(e_d2), key);
d_d3 = decryption(double(e_d3), key);
d_d = cat(3,d_d1,d_d2,d_d3);
imshow(uint8(d_d),'Border','tight');%——————————

% 给三维密文图像添加椒盐噪声
e_sp = imnoise(uint8(e), 'salt & pepper', 0.1);
% 伴有椒盐噪声的密文图像
imshow(uint8(e_sp),'Border','tight');%——————————
e_sp1 = double(e_sp(:,:,1));
e_sp2 = double(e_sp(:,:,2));
e_sp3 = double(e_sp(:,:,3));
% 解密得到三维明文图像
d_sp1 = decryption(double(e_sp1), key);
d_sp2 = decryption(double(e_sp2), key);
d_sp3 = decryption(double(e_sp3), key);
d_sp = cat(3,d_sp1,d_sp2,d_sp3);
imshow(uint8(d_sp),'Border','tight');%——————————

% 给三维密文图像添加斑点噪声
e_s = imnoise(uint8(e), 'speckle', 0.01);
% 伴有斑点噪声的密文图像
imshow(uint8(e_s),'Border','tight');%——————————
e_s1 = double(e_s(:,:,1));
e_s2 = double(e_s(:,:,2));
e_s3 = double(e_s(:,:,3));
% 解密得到三维明文图像
d_s1 = decryption(double(e_s1), key);
d_s2 = decryption(double(e_s2), key);
d_s3 = decryption(double(e_s3), key);
d_s = cat(3,d_s1,d_s2,d_s3);
imshow(uint8(d_s),'Border','tight');%——————————