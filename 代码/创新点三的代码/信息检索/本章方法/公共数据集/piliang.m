clear;clc;

Path = 'C:\Users\JianBo.X\Desktop\加密域\代码\批量产生彩色密文图像\公共数据集\划分八个区间';
File = dir(fullfile(Path,'*.jpg'));
K=length(File);
FileNames = {File.name};

for i=1:K
    Name = char(FileNames(i));
    
    % 原图
    img = imread(Name);
    img_1 = double(img(:,:,1));
    e_1 = encryption(img_1,[1 2 3 4]);
    img_2 = double(img(:,:,2));
    e_2 = encryption(img_2,[1 2 3 4]);
    img_3 = double(img(:,:,3));
    e_3 = encryption(img_3,[1 2 3 4]);
    
    e = cat(3,e_1,e_2,e_3);
    imwrite(uint8(e), ['C:\Users\JianBo.X\Desktop\加密域\代码\批量产生彩色密文图像\公共数据集\划分八个区间\Data_encryption\Tactile\Validate\',Name,'.jpg']);
end