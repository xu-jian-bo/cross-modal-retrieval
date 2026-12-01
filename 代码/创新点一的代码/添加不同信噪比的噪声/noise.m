clear;clc;

Path = 'C:\Users\JianBo.X\Desktop\香农检索\公共数据集\Data_96\Vision\Training';
File = dir(fullfile(Path,'*.jpg'));
K=length(File);
FileNames = {File.name};
for i=1:K
    Name = char(FileNames(i));
    A = imread(Name);
    [image,noise1] = get_SNR(A,-12);
    imwrite(image, ['C:\Users\JianBo.X\Desktop\香农检索\公共数据集\Data_96_SNR\SNR_12dB\Vision\Training\',Name,'.jpg'])
end

Path = 'C:\Users\JianBo.X\Desktop\香农检索\公共数据集\Data_96\Vision\Validate';
File = dir(fullfile(Path,'*.jpg'));
K=length(File);
FileNames = {File.name};
for i=1:K
    Name = char(FileNames(i));
    A = imread(Name);
    [image,noise1] = get_SNR(A,-12);
    imwrite(image, ['C:\Users\JianBo.X\Desktop\香农检索\公共数据集\Data_96_SNR\SNR_12dB\Vision\Validate\',Name,'.jpg'])
end

Path = 'C:\Users\JianBo.X\Desktop\香农检索\公共数据集\Data_96\Vision\Testing';
File = dir(fullfile(Path,'*.jpg'));
K=length(File);
FileNames = {File.name};
for i=1:K
    Name = char(FileNames(i));
    A = imread(Name);
    [image,noise1] = get_SNR(A,-12);
    imwrite(image, ['C:\Users\JianBo.X\Desktop\香农检索\公共数据集\Data_96_SNR\SNR_12dB\Vision\Testing\',Name,'.jpg'])
end

Path = 'C:\Users\JianBo.X\Desktop\香农检索\公共数据集\Data_96\Audio\Training';
File = dir(fullfile(Path,'*.jpg'));
K=length(File);
FileNames = {File.name};
for i=1:K
    Name = char(FileNames(i));
    A = imread(Name);
    [image,noise1] = get_SNR(A,-12);
    imwrite(image, ['C:\Users\JianBo.X\Desktop\香农检索\公共数据集\Data_96_SNR\SNR_12dB\Audio\Training\',Name,'.jpg'])
end

Path = 'C:\Users\JianBo.X\Desktop\香农检索\公共数据集\Data_96\Audio\Validate';
File = dir(fullfile(Path,'*.jpg'));
K=length(File);
FileNames = {File.name};
for i=1:K
    Name = char(FileNames(i));
    A = imread(Name);
    [image,noise1] = get_SNR(A,-12);
    imwrite(image, ['C:\Users\JianBo.X\Desktop\香农检索\公共数据集\Data_96_SNR\SNR_12dB\Audio\Validate\',Name,'.jpg'])
end

Path = 'C:\Users\JianBo.X\Desktop\香农检索\公共数据集\Data_96\Audio\Testing';
File = dir(fullfile(Path,'*.jpg'));
K=length(File);
FileNames = {File.name};
for i=1:K
    Name = char(FileNames(i));
    A = imread(Name);
    [image,noise1] = get_SNR(A,-12);
    imwrite(image, ['C:\Users\JianBo.X\Desktop\香农检索\公共数据集\Data_96_SNR\SNR_12dB\Audio\Testing\',Name,'.jpg'])
end

Path = 'C:\Users\JianBo.X\Desktop\香农检索\公共数据集\Data_96\Tactile\Training';
File = dir(fullfile(Path,'*.jpg'));
K=length(File);
FileNames = {File.name};
for i=1:K
    Name = char(FileNames(i));
    A = imread(Name);
    [image,noise1] = get_SNR(A,-12);
    imwrite(image, ['C:\Users\JianBo.X\Desktop\香农检索\公共数据集\Data_96_SNR\SNR_12dB\Tactile\Training\',Name,'.jpg'])
end

Path = 'C:\Users\JianBo.X\Desktop\香农检索\公共数据集\Data_96\Tactile\Validate';
File = dir(fullfile(Path,'*.jpg'));
K=length(File);
FileNames = {File.name};
for i=1:K
    Name = char(FileNames(i));
    A = imread(Name);
    [image,noise1] = get_SNR(A,-12);
    imwrite(image, ['C:\Users\JianBo.X\Desktop\香农检索\公共数据集\Data_96_SNR\SNR_12dB\Tactile\Validate\',Name,'.jpg'])
end

Path = 'C:\Users\JianBo.X\Desktop\香农检索\公共数据集\Data_96\Tactile\Testing';
File = dir(fullfile(Path,'*.jpg'));
K=length(File);
FileNames = {File.name};
for i=1:K
    Name = char(FileNames(i));
    A = imread(Name);
    [image,noise1] = get_SNR(A,-12);
    imwrite(image, ['C:\Users\JianBo.X\Desktop\香农检索\公共数据集\Data_96_SNR\SNR_12dB\Tactile\Testing\',Name,'.jpg'])
end