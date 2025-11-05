function [dataSet, class] = loadDataset(datasetName)
% loadDataset: Loads dataset features and corresponding class labels from Excel files
%
% Input:
%   datasetName - Name of the dataset to load (e.g., 'iris', 'wine', 'blobs')
%
% Outputs:
%   dataSet - Feature matrix (num_samples x num_features)
%   class   - Class label vector (num_samples x 1), where each element is the true cluster label of the sample

    % Use a switch-case structure to handle different datasets
    switch datasetName
        % ------------------------------ 2D Feature Datasets ------------------------------
        case 'lsun'
            data_xlx = xlsread('lsun.xlsx', 1);
            dataSet = data_xlx(:, 1:2);   % 2 features
            class = data_xlx(:, 3);       % Class labels in 3rd column

        case 'Circle_2classes'
            data_xlx = xlsread('Circle_2classes.xlsx', 1);
            dataSet = data_xlx(:, 1:2);   % 2 features
            class = data_xlx(:, 3);       % Class labels in 3rd column

        case 'banana'
            data_xlx = xlsread('banana.xlsx', 1);
            dataSet = data_xlx(:, 1:2);   % 2 features
            class = data_xlx(:, 3);       % Class labels in 3rd column

        case 'cassini'
            data_xlx = xlsread('cassini.xlsx', 1);
            dataSet = data_xlx(:, 1:2);   % 2 features
            class = data_xlx(:, 3);       % Class labels in 3rd column

        case 'ds3c3s6'
            data_xlx = xlsread('ds3c3s6.xlsx', 1);
            dataSet = data_xlx(:, 1:2);   % 2 features
            class = data_xlx(:, 3);       % Class labels in 3rd column

        case 'zelnik'
            data_xlx = xlsread('zelnik.xlsx', 1);
            dataSet = data_xlx(:, 1:2);   % 2 features
            class = data_xlx(:, 3);       % Class labels in 3rd column

        case 'aggregation'
            data_xlx = xlsread('aggregation.xlsx', 1);
            dataSet = data_xlx(:, 1:2);   % 2 features
            class = data_xlx(:, 3);       % Class labels in 3rd column

        case 'DS850'
            data_xlx = xlsread('DS850.xlsx', 1);
            dataSet = data_xlx(:, 1:2);   % 2 features
            class = data_xlx(:, 3);       % Class labels in 3rd column

        case 'DS850_noise'
            data_xlx = xlsread('DS850_noise.xlsx', 1);
            dataSet = data_xlx(:, 1:2);   % 2 features (with noise)
            class = data_xlx(:, 3);       % Class labels in 3rd column

        case 'spiral'
            data_xlx = xlsread('spiral.xlsx', 1);
            dataSet = data_xlx(:, 1:2);   % 2 features
            class = data_xlx(:, 3);       % Class labels in 3rd column

        case '2sp2glob'
            data_xlx = xlsread('2sp2glob.xlsx', 1);
            dataSet = data_xlx(:, 1:2);   % 2 features
            class = data_xlx(:, 3);       % Class labels in 3rd column

        case 'longsquare'
            data_xlx = xlsread('longsquare.xlsx', 1);
            dataSet = data_xlx(:, 1:2);   % 2 features
            class = data_xlx(:, 3);       % Class labels in 3rd column

        case 'triangle1'
            data_xlx = xlsread('triangle1.xlsx', 1);
            dataSet = data_xlx(:, 1:2);   % 2 features
            class = data_xlx(:, 3);       % Class labels in 3rd column

        case 'circle'
            data_xlx = xlsread('circle.xlsx', 1);
            dataSet = data_xlx(:, 1:2);   % 2 features
            class = data_xlx(:, 3);       % Class labels in 3rd column

        case 'zelnik6'
            data_xlx = xlsread('zelnik6.xlsx', 1);
            dataSet = data_xlx(:, 1:2);   % 2 features
            class = data_xlx(:, 3);       % Class labels in 3rd column

        case 'zelnik1'
            data_xlx = xlsread('zelnik1.xlsx', 1);
            dataSet = data_xlx(:, 1:2);   % 2 features
            class = data_xlx(:, 3);       % Class labels in 3rd column

        case 'zelnik1_noise'
            data_xlx = xlsread('zelnik1_noise.xlsx', 1);
            dataSet = data_xlx(:, 1:2);   % 2 features (with noise)
            class = data_xlx(:, 3);       % Class labels in 3rd column

        case 'DS-577'
            data_xlx = xlsread('DS-577.xlsx', 1);
            dataSet = data_xlx(:, 1:2);   % 2 features
            class = data_xlx(:, 3);       % Class labels in 3rd column

        case '2dnormals'
            data_xlx = xlsread('2dnormals.xlsx', 1);
            dataSet = data_xlx(:, 1:2);   % 2 features
            class = data_xlx(:, 3);       % Class labels in 3rd column

        case 'unbalance'
            data_xlx = xlsread('unbalance.xlsx', 1);
            dataSet = data_xlx(:, 1:2);   % 2 features (unbalanced clusters)
            class = data_xlx(:, 3);       % Class labels in 3rd column

        case 'blobs'
            data_xlx = xlsread('blobs.xlsx', 1);
            dataSet = data_xlx(:, 1:2);   % 2 features
            class = data_xlx(:, 3);       % Class labels in 3rd column

        case 'blobs_noise'
            data_xlx = xlsread('blobs_noise.xlsx', 1);
            dataSet = data_xlx(:, 1:2);   % 2 features (with noise)
            class = data_xlx(:, 3);       % Class labels in 3rd column

        case 't7'
            data_xlx = xlsread('t7.xlsx', 1);
            dataSet = data_xlx(:, 1:2);   % 2 features
            class = data_xlx(:, 3);       % Class labels in 3rd column

        case 'am128'
            data_xlx = xlsread('am128.xlsx', 1);
            dataSet = data_xlx(:, 1:2);   % 2 features
            class = data_xlx(:, 3);       % Class labels in 3rd column

        case '3MC'
            data_xlx = xlsread('3MC.xlsx', 1);
            dataSet = data_xlx(:, 1:2);   % 2 features
            class = data_xlx(:, 3);       % Class labels in 3rd column

        case 'ds4c2sc8'
            data_xlx = xlsread('ds4c2sc8.xlsx', 1);
            dataSet = data_xlx(:, 1:2);   % 2 features
            class = data_xlx(:, 3);       % Class labels in 3rd column

        case '2sp2glob(2)'
            data_xlx = xlsread('2sp2glob (2).xlsx', 1);  % Note: Space in filename
            dataSet = data_xlx(:, 1:2);   % 2 features
            class = data_xlx(:, 3);       % Class labels in 3rd column

        % ------------------------------ 3D Feature Datasets ------------------------------
        case 'hepta'
            data_xlx = xlsread('hepta.xlsx', 1);
            dataSet = data_xlx(:, 1:3);   % 3 features
            class = data_xlx(:, 4);       % Class labels in 4th column

        case 'tetra'
            data_xlx = xlsread('tetra.xlsx', 1);
            dataSet = data_xlx(:, 1:3);   % 3 features
            class = data_xlx(:, 4);       % Class labels in 4th column

        case 'chainlink'
            data_xlx = xlsread('chainlink.xlsx', 1);
            dataSet = data_xlx(:, 1:3);   % 3 features
            class = data_xlx(:, 4);       % Class labels in 4th column

        case 'atom'
            data_xlx = xlsread('atom.xlsx', 1);
            dataSet = data_xlx(:, 1:3);   % 3 features
            class = data_xlx(:, 4);       % Class labels in 4th column

        case 'cuboids'
            data_xlx = xlsread('cuboids.xlsx', 1);
            dataSet = data_xlx(:, 1:3);   % 3 features
            class = data_xlx(:, 4);       % Class labels in 4th column

        case 'hypercube'
            data_xlx = xlsread('hypercube.xlsx', 1);
            dataSet = data_xlx(:, 1:3);   % 3 features
            class = data_xlx(:, 4);       % Class labels in 4th column

        case 'xor'
            data_xlx = xlsread('xor.xlsx', 1);
            dataSet = data_xlx(:, 1:3);   % 3 features
            class = data_xlx(:, 4);       % Class labels in 4th column

        % ------------------------------ High-Dimensional Datasets ------------------------------
        case 'iris'
            data_xlx = xlsread('iris.xlsx', 1);
            dataSet = data_xlx(:, 1:4);   % 4 features (sepal/petal measurements)
            class = data_xlx(:, 5);       % Class labels in 5th column

        case 'wine'
            data_xlx = xlsread('wine.xlsx', 1);
            dataSet = data_xlx(:, 1:13);  % 13 features (wine chemical properties)
            class = data_xlx(:, 14);      % Class labels in 14th column

        case 'glass'
            data_xlx = xlsread('glass.xlsx', 1);
            dataSet = data_xlx(:, 1:9);   % 9 features (glass composition)
            class = data_xlx(:, 10);      % Class labels in 10th column

        case 'seeds'
            data_xlx = xlsread('seeds.xlsx', 1);
            dataSet = data_xlx(:, 1:7);   % 7 features (seed geometric properties)
            class = data_xlx(:, 8);       % Class labels in 8th column

        case 'yeast'
            data_xlx = xlsread('yeast.xlsx', 1);
            dataSet = data_xlx(:, 1:8);   % 8 features (yeast gene expression)
            class = data_xlx(:, 9);       % Class labels in 9th column

        case 'wdbc'
            data_xlx = xlsread('wdbc.xlsx', 1);
            dataSet = data_xlx(:, 1:30);  % 30 features (breast cancer metrics)
            class = data_xlx(:, 31);      % Class labels in 31st column

        case 'vehicl'
            data_xlx = xlsread('vehicl.xlsx', 1);
            dataSet = data_xlx(:, 1:18);  % 18 features (vehicle shape descriptors)
            class = data_xlx(:, 19);      % Class labels in 19th column

        case 'vertebral_column'
            data_xlx = xlsread('vertebral_column.xlsx', 1);
            dataSet = data_xlx(:, 1:6);   % 6 features (spinal measurements)
            class = data_xlx(:, 7);       % Class labels in 7th column

        % ------------------------------ Image Datasets (1024 features) ------------------------------
        case 'Yale'
            data_xlx = xlsread('Yale.xlsx', 1);
            dataSet = data_xlx(:, 1:1024);% 1024 features (face image pixels)
            class = data_xlx(:, 1025);    % Class labels in 1025th column

        case 'Jaffe50'
            data_xlx = xlsread('Jaffe50.xlsx', 1);
            dataSet = data_xlx(:, 1:1024);% 1024 features (face image pixels)
            class = data_xlx(:, 1025);    % Class labels in 1025th column

        % Handle unsupported datasets
        otherwise
            error('Dataset name not recognized: %s', datasetName);
    end
end