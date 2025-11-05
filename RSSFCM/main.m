clc; 
clear all;

%% Dataset loading
% Load the dataset and its corresponding class labels
% Input: Dataset name ('iris' in this case)
% Output: dataSet - Feature matrix of the dataset
%         class - True class labels of the data samples
[dataSet, class] = loadDataset('iris');

%% Initial parameter setup
% Get unique class labels from the dataset
uniqueClasses = unique(class); 
% Determine the number of clusters based on the number of unique classes
num_clusters = numel(uniqueClasses); 
% Maximum number of iterations for the clustering algorithm
iter = 1000;
% Total number of data samples (rows in the feature matrix)
num_data = size(dataSet,1);
% Transpose the class label vector for consistent dimension
class = class';

% Example dataset names that can be used (commented out):
% lsun\longsquare\DS850
% zelnik1\spiral\circle
% iris\blobs\wdbc\wine

%% Semi-supervised information membership calculation
% Compute membership matrix and related semi-supervised information
% Input: Dataset name ('iris' here), number of clusters, number of data samples
% Output: uij - Membership matrix from semi-supervised information
%         fj - Auxiliary semi-supervised information parameter
[uij, fj] = get_membership('iris', num_clusters, num_data); % Usable datasets: iris\blobs\wdbc

% Initialize a matrix to store intermediate membership values (to be updated)
uij1 = zeros(size(uij));

%% Cluster center initialization
% Initialize the initial cluster centers based on the dataset
% Input: Dataset name ('iris') and the feature matrix
% Output: centers - Initial cluster centers matrix
[centers] = getInitialCenters('iris', dataSet);

%% Algorithm execution
% Regularization parameter for the RSSFCM algorithm
r = 1;

% Run the RSSFCM (Regularized Semi-Supervised Fuzzy C-Means) algorithm
% Inputs:
%   r - Regularization parameter
%   num_data - Number of data samples
%   num_clusters - Number of clusters
%   iter - Maximum iterations
%   dataSet - Feature matrix
%   fj - Semi-supervised auxiliary parameter
%   uij - Initial membership matrix from semi-supervised info
%   centers - Initial cluster centers
%   class - True class labels (for potential validation)
% Outputs:
%   centers - Final cluster centers after convergence
%   U - Final membership matrix
%   s - Additional output parameter (algorithm-specific)
%   kesi - Additional output parameter (algorithm-specific)
[centers, U, s, kesi] = RSSFCM(r, num_data, num_clusters, iter, dataSet, fj, uij, centers, class);