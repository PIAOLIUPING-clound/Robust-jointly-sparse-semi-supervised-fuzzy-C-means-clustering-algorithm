function [statistic, ACC, PE, RE, ARI, NMI] = accuray_measures(new_class, class)
% accuray_measures: Evaluates clustering performance using multiple metrics
%
% Inputs:
%   new_class - Predicted cluster labels from the clustering algorithm
%   class - True ground-truth class labels of the data
%
% Outputs:
%   statistic - Performance statistics matrix (rows=clusters, cols=cluster size + class counts + purity)
%   ACC - Accuracy (overall correctness of cluster assignments)
%   PE - Precision (average purity of each cluster)
%   RE - Recall (average proportion of true class captured by each cluster)
%   ARI - Adjusted Rand Index (measures similarity between predicted and true labels)
%   NMI - Normalized Mutual Information (measures shared information between labels)

% Get cluster sizes and indices of samples in each cluster via helper function
[sums, cluster] = equation(new_class);
r = length(new_class);  % Total number of data samples
l = length(sums);       % Number of clusters
cs = unique(class);     % Unique true class labels
n = length(cs) + 2;     % Column count for statistic matrix (size + class counts + purity)
statistic = zeros(l, n);% Initialize statistics matrix
statistic(:, 1) = sums; % First column: size of each cluster
ms = 0;                 % Total number of correctly assigned samples
PE = 0;                 % Accumulator for precision
ACC = 0;                % Accuracy (to be computed)
RE = 0;                 % Accumulator for recall
true_class = zeros(1, r);% Binary vector indicating correct assignments (1=correct)

% Calculate cluster purity and accumulate correct assignments
for i = 1:l
    % Get count of each true class within the current cluster (via helper function)
    s = class_distribution(setdiff(cluster(i, :), 0), cs, class);
    
    % Fill statistic matrix with class counts for the current cluster
    for j = 2:n-1
        statistic(i, j) = s(j-1);
    end
    
    % Find the most frequent true class in the current cluster (max count and index)
    [maxvalue, maxrow] = max(s);
    attr_class = unique(class);
    
    % Mark samples as correctly assigned if they belong to the most frequent true class
    for clusteri = 1:length(setdiff(cluster(i, :), 0))
        if isequal(class(cluster(i, clusteri)), attr_class(maxrow))
            true_class(cluster(i, clusteri)) = 1;
        end
    end
    
    % Update cluster purity (max class count / cluster size) and precision accumulator
    statistic(i, n) = maxvalue / sums(i);
    PE = PE + maxvalue / sums(i);
    ms = ms + max(s);  % Accumulate total correct assignments
end

% Calculate recall (average proportion of true class captured by clusters)
for i = 1:l
    % Get the max true class count in the current cluster
    [maxvalue, maxrow] = max(statistic(i, [2:n-1]));
    % Avoid division by zero: sum of the true class across all clusters
    if sum(statistic(:, maxrow + 1)) ~= 0
        RE = RE + maxvalue / sum(statistic(:, maxrow + 1));
    end
end

% Compute final evaluation metrics
ACC = ms / r;               % Overall accuracy
PE = PE / l;                % Average precision (cluster purity)
RE = RE / l;                % Average recall
ARI = CorrectedRandIndex(new_class, class);  % Adjusted Rand Index (via helper)
NMI = MutualInfromation(new_class, class);   % Normalized Mutual Information (via helper)
end


function [sum, class] = equation(Column)
% equation: Helper function to get cluster sizes and sample indices per cluster
%
% Input:
%   Column - Predicted cluster labels (vector)
%
% Outputs:
%   sum - Vector of cluster sizes (one value per unique cluster)
%   class - Matrix where each row contains indices of samples in a cluster

k = unique(Column);        % Get unique cluster IDs
m = length(k);             % Number of clusters
n = length(Column);        % Total number of samples
sum = zeros(1, m);         % Initialize cluster size vector
class = zeros(m, n);       % Initialize sample index matrix (max size = n)

% Count samples per cluster and record their indices
for i = 1:n
    for j = 1:m
        if isequal(Column(i), k(j))
            sum(j) = sum(j) + 1;          % Increment cluster size
            class(j, sum(j)) = i;         % Store sample index in the cluster row
        end
    end
end
end


function ARI = CorrectedRandIndex(X, Y)
% CorrectedRandIndex: Computes Adjusted Rand Index (ARI) to measure label similarity
%
% Inputs:
%   X - Predicted cluster labels (vector)
%   Y - True ground-truth labels (vector)
%
% Output:
%   ARI - Adjusted Rand Index (range: [-1, 1], 1 = perfect match)

r = length(X);                 % Total number of samples
xk = unique(X);                % Unique predicted cluster IDs
xk_len = length(xk);           % Number of predicted clusters
yk = unique(Y);                % Unique true class IDs
yk_len = length(yk);           % Number of true classes
Nx = 0;                        % Accumulator for pairwise agreements
N = zeros(xk_len, yk_len);     % Contingency matrix (predicted x true)

% Build contingency matrix and count pairwise agreements
for i = 1:xk_len
    for j = 1:yk_len
        % Find samples in predicted cluster i and true class j
        A = find(X == xk(i));
        B = find(Y == yk(j));
        C = intersect(A, B);  % Samples in both cluster i and class j
        N(i, j) = length(C);  % Update contingency matrix
        
        % Count pairs of samples that are in the same predicted cluster and true class
        Nx = Nx + N(i, j) * (N(i, j) - 1) / 2;
    end
end

% Calculate sum of pairwise agreements within predicted clusters
Ax = 0;
a = zeros(1, xk_len);  % Sizes of predicted clusters
for i = 1:xk_len
    a(i) = sum(N(i, :));  % Size of predicted cluster i
    Ax = Ax + a(i) * (a(i) - 1) / 2;
end

% Calculate sum of pairwise agreements within true classes
Bx = 0;
b = zeros(1, yk_len);  % Sizes of true classes
for i = 1:yk_len
    b(i) = sum(N(:, i));  % Size of true class i
    Bx = Bx + b(i) * (b(i) - 1) / 2;
end

% Compute ARI using the corrected formula (accounts for chance)
expected = Ax * Bx / (r * (r - 1) / 2);  % Expected agreements by chance
max_possible = (Ax + Bx) / 2;            % Maximum possible agreements
ARI = (Nx - expected) / (max_possible - expected);
end


function NMI = MutualInfromation(A, B)
% MutualInfromation: Computes Normalized Mutual Information (NMI) between two label sets
%
% Inputs:
%   A - Predicted cluster labels (vector)
%   B - True ground-truth labels (vector)
%
% Output:
%   NMI - Normalized Mutual Information (range: [0, 1], 1 = perfect match)

% Validate input: label vectors must have the same length
if length(A) ~= length(B)
    error('length(A) must equal length(B)');
end

total = length(A);            % Total number of samples
A_ids = unique(A);            % Unique predicted cluster IDs
B_ids = unique(B);            % Unique true class IDs
AL = length(A_ids);           % Number of predicted clusters
BL = length(B_ids);           % Number of true classes
MI = 0;                       % Mutual Information (to be computed)

% Calculate Mutual Information (MI)
for i = 1:AL
    idA = A_ids(i);
    for j = 1:BL
        idB = B_ids(j);
        % Find samples in predicted cluster i and true class j
        idAOccur = find(A == idA);
        idBOccur = find(B == idB);
        idABOccur = intersect(idAOccur, idBOccur);
        
        % Probabilities: P(A=i), P(B=j), P(A=i ∩ B=j)
        px = length(idAOccur) / total;
        py = length(idBOccur) / total;
        pxy = length(idABOccur) / total;
        
        % Update MI (add epsilon to avoid log2(0))
        MI = MI + pxy * log2(pxy / (px * py) + eps);
    end
end

% Calculate Entropy of predicted clusters (Hx)
Hx = 0;
for i = 1:AL
    idA = A_ids(i);
    idAOccurCount = length(find(A == idA));
    Hx = Hx - (idAOccurCount / total) * log2(idAOccurCount / total + eps);
end

% Calculate Entropy of true classes (Hy)
Hy = 0;
for j = 1:BL
    idB = B_ids(j);
    idBOccurCount = length(find(B == idB));
    Hy = Hy - (idBOccurCount / total) * log2(idBOccurCount / total + eps);
end

% Normalize MI by the average of Hx and Hy (standard NMI formula)
NMI = 2 * MI / (Hx + Hy);
end


function sum = class_distribution(class, attribute, data)
% class_distribution: Helper function to count samples of each true class in a cluster
%
% Inputs:
%   class - Indices of samples in the current cluster
%   attribute - Unique true class labels
%   data - Full vector of true class labels for all samples
%
% Output:
%   sum - Vector of counts (one count per unique true class)

n = length(class);       % Number of samples in the cluster
k = length(attribute);   % Number of unique true classes
sum = zeros(1, k);       % Initialize count vector

% Count how many samples in the cluster belong to each true class
for i = 1:n
    for j = 1:k
        if isequal(data(class(i)), attribute(j))
            sum(j) = sum(j) + 1;
        end
    end
end
end