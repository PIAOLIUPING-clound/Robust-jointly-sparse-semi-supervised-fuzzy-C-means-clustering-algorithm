function [uij, fj] = get_membership(sample_name, num_clusters, num_data)
% get_membership: Generates semi-supervised membership matrix and indicator vector
%                 for specific datasets, used in semi-supervised clustering algorithms.
%
% Inputs:
%   sample_name - Name of the target dataset (e.g., 'iris', 'wine', 'blobs')
%   num_clusters - Number of clusters in the dataset
%   num_data - Total number of data samples in the dataset
%
% Outputs:
%   uij - Membership matrix (num_clusters x num_data), where uij(k,i)=1 means 
%         sample i is explicitly assigned to cluster k (semi-supervised info), 0 otherwise
%   fj - Indicator vector (1 x num_data), where fj(i)=1 means sample i has 
%        semi-supervised membership info, 0 otherwise

% Initialize membership matrix and indicator vector with zeros
uij = zeros(num_clusters, num_data);
fj = zeros(1, num_data);

% Assign semi-supervised membership based on the target dataset
switch sample_name
    % ------------------------------ Iris Dataset ------------------------------
    case 'iris'
        for j = 1:num_clusters
            for i = 1:num_data
                % Assign samples 1-30 to cluster 1 (with supervision)
                if i <= 30
                    uij(1, i) = 1;
                    fj(i) = 1;
                % Assign samples 46-76 to cluster 2 (with supervision)
                elseif i >= 46 && i <= 76
                    uij(2, i) = 1;
                    fj(i) = 1;
                % Assign samples 91-130 to cluster 3 (with supervision)
                elseif i >= 91 && i <= 130
                    uij(3, i) = 1;
                    fj(i) = 1;
                % Assign samples 136-140 to cluster 1 (with supervision)
                elseif i >= 136 && i <= 140
                    uij(1, i) = 1;
                    fj(i) = 1;
                % Assign samples 141-145 to cluster 2 (with supervision)
                elseif i >= 141 && i <= 145
                    uij(2, i) = 1;
                    fj(i) = 1;
                % Assign samples 146-150 to cluster 3 (with supervision)
                elseif i >= 146 && i <= 150
                    uij(3, i) = 1;
                    fj(i) = 1;
                end
            end
        end

    % ------------------------------ Wine Dataset ------------------------------
    case 'wine'
        for j = 1:num_clusters
            for i = 1:num_data
                % Assign samples 1-59 to cluster 1 (with supervision)
                if i <= 59
                    uij(1, i) = 1;
                    fj(i) = 1;
                % No supervision for other samples
                else
                    uij(j, i) = 0;
                    fj(i) = 0;
                end
            end
        end

    % ------------------------------ Banana Dataset ------------------------------
    case 'banana'
        for j = 1:num_clusters
            for i = 1:num_data
                % Assign samples 1-500 to cluster 1 (with supervision)
                if i <= 500
                    uij(1, i) = 1;
                    fj(i) = 1;
                % No supervision for other samples
                else
                    uij(:, i) = 0;
                    fj(i) = 0;
                end
            end
        end

    % ------------------------------ Cassini Dataset ------------------------------
    case 'cassini'
        for j = 1:num_clusters
            for i = 1:num_data
                % Assign samples 1-200 to cluster 1 (with supervision)
                if i <= 200
                    uij(1, i) = 1;
                    fj(i) = 1;
                % Assign samples 401-601 to cluster 2 (with supervision)
                elseif i >= 401 && i <= 601
                    uij(2, i) = 1;
                    fj(i) = 1;
                % Assign samples 801-901 to cluster 3 (with supervision)
                elseif i >= 801 && i <= 901
                    uij(3, i) = 1;
                    fj(i) = 1;
                end
            end
        end

    % ------------------------------ ds3c3s6 Dataset ------------------------------
    case 'ds3c3s6'
        for j = 1:num_clusters
            for i = 1:num_data
                % Assign samples 1-50 to cluster 1 (with supervision)
                if i <= 50
                    uij(1, i) = 1;
                    fj(i) = 1;
                % Assign samples 80-130 to cluster 2 (with supervision)
                elseif i >= 80 && i <= 130
                    uij(2, i) = 1;
                    fj(i) = 1;
                % Assign samples 277-327 to cluster 3 (with supervision)
                elseif i >= 277 && i <= 327
                    uij(3, i) = 1;
                    fj(i) = 1;
                % Assign samples 564-614 to cluster 4 (with supervision)
                elseif i >= 564 && i <= 614
                    uij(4, i) = 1;
                    fj(i) = 1;
                % Assign samples 620-670 to cluster 5 (with supervision)
                elseif i >= 620 && i <= 670
                    uij(5, i) = 1;
                    fj(i) = 1;
                % Assign samples 755-805 to cluster 6 (with supervision)
                elseif i >= 755 && i <= 805
                    uij(6, i) = 1;
                    fj(i) = 1;
                end
            end
        end

    % ------------------------------ lsun Dataset ------------------------------
    case 'lsun'
        for j = 1:num_clusters
            for i = 1:num_data
                % Assign samples 1-200 to cluster 1 (with supervision)
                if i <= 200
                    uij(1, i) = 1;
                    fj(i) = 1;
                % Assign samples 201-250 to cluster 2 (with supervision)
                elseif i >= 201 && i <= 250
                    uij(2, i) = 1;
                    fj(i) = 1;
                % Assign samples 301-350 to cluster 3 (with supervision)
                elseif i >= 301 && i <= 350
                    uij(3, i) = 1;
                    fj(i) = 1;
                end
            end
        end

    % ------------------------------ zelnik Dataset ------------------------------
    case 'zelnik'
        for j = 1:num_clusters
            for i = 1:num_data
                % Assign samples 1-30 to cluster 1 (with supervision)
                if i <= 30
                    uij(1, i) = 1;
                    fj(i) = 1;
                % Assign samples 62-92 to cluster 2 (with supervision)
                elseif i >= 62 && i <= 92
                    uij(2, i) = 1;
                    fj(i) = 1;
                % Assign samples 201-231 to cluster 3 (with supervision)
                elseif i >= 201 && i <= 231
                    uij(3, i) = 1;
                    fj(i) = 1;
                end
            end
        end

    % ------------------------------ d6 Dataset ------------------------------
    case 'd6'
        for j = 1:num_clusters
            for i = 1:num_data
                % Assign samples 1-200 to cluster 1 (with supervision)
                if i <= 200
                    uij(1, i) = 1;
                    fj(i) = 1;
                % Assign samples 800-1000 to cluster 1 (with supervision)
                elseif i >= 800 && i <= 1000
                    uij(1, i) = 1;
                    fj(i) = 1;
                % Assign samples 1001-1050 to cluster 2 (with supervision)
                elseif i >= 1001 && i <= 1050
                    uij(2, i) = 1;
                    fj(i) = 1;
                % Assign samples 1101-1150 to cluster 3 (with supervision)
                elseif i >= 1101 && i <= 1150
                    uij(3, i) = 1;
                    fj(i) = 1;
                % Assign samples 1201-1500 to cluster 2 (with supervision)
                elseif i >= 1201 && i <= 1500
                    uij(2, i) = 1;
                    fj(i) = 1;
                end
            end
        end

    % ------------------------------ aggregation Dataset ------------------------------
    case 'aggregation'
        for j = 1:num_clusters
            for i = 1:num_data
                % Assign samples 1-50 to cluster 3 (with supervision)
                if i <= 50
                    uij(3, i) = 1;
                    fj(i) = 1;
                % Assign samples 171-191 to cluster 2 (with supervision)
                elseif i >= 171 && i <= 191
                    uij(2, i) = 1;
                    fj(i) = 1;
                % Assign samples 207-307 to cluster 5 (with supervision)
                elseif i >= 207 && i <= 307
                    uij(5, i) = 1;
                    fj(i) = 1;
                % Assign samples 478-528 to cluster 6 (with supervision)
                elseif i >= 478 && i <= 528
                    uij(6, i) = 1;
                    fj(i) = 1;
                % Assign samples 580-630 to cluster 7 (with supervision)
                elseif i >= 580 && i <= 630
                    uij(7, i) = 1;
                    fj(i) = 1;
                % Assign samples 710-740 to cluster 6 (with supervision)
                elseif i >= 710 && i <= 740
                    uij(6, i) = 1;
                    fj(i) = 1;
                % Assign samples 755-775 to cluster 1 (with supervision)
                elseif i >= 755 && i <= 775
                    uij(1, i) = 1;
                    fj(i) = 1;
                end
            end
        end

    % ------------------------------ DS850 Dataset ------------------------------
    case 'DS850'
        for j = 1:num_clusters
            for i = 1:num_data
                % Assign samples 580-640 to cluster 1 (with supervision)
                if i >= 580 && i <= 640
                    uij(1, i) = 1;
                    fj(i) = 1;
                % Assign samples 1-60 to cluster 2 (with supervision)
                elseif i >= 1 && i <= 60
                    uij(2, i) = 1;
                    fj(i) = 1;
                % Assign samples 398-458 to cluster 3 (with supervision)
                elseif i >= 398 && i <= 458
                    uij(3, i) = 1;
                    fj(i) = 1;
                % Assign samples 198-258 to cluster 4 (with supervision)
                elseif i >= 198 && i <= 258
                    uij(4, i) = 1;
                    fj(i) = 1;
                % Assign samples 701-760 to cluster 5 (with supervision)
                elseif i >= 701 && i <= 760
                    uij(5, i) = 1;
                    fj(i) = 1;
                end
            end
        end

    % ------------------------------ spiral Dataset ------------------------------
    case 'spiral'
        for j = 1:num_clusters
            for i = 1:num_data
                % Assign samples 1-50 to cluster 1 (with supervision)
                if i <= 50
                    uij(1, i) = 1;
                    fj(i) = 1;
                % Assign samples 107-157 to cluster 2 (with supervision)
                elseif i >= 107 && i <= 157
                    uij(2, i) = 1;
                    fj(i) = 1;
                % Assign samples 208-258 to cluster 3 (with supervision)
                elseif i >= 208 && i <= 258
                    uij(3, i) = 1;
                    fj(i) = 1;
                end
            end
        end

    % ------------------------------ glass Dataset ------------------------------
    case 'glass'
        for j = 1:num_clusters
            for i = 1:num_data
                % Assign samples 1-40 to cluster 1 (with supervision)
                if i <= 40
                    uij(1, i) = 1;
                    fj(i) = 1;
                % Assign samples 71-110 to cluster 2 (with supervision)
                elseif i >= 71 && i <= 110
                    uij(2, i) = 1;
                    fj(i) = 1;
                % Assign samples 147-157 to cluster 3 (with supervision)
                elseif i >= 147 && i <= 157
                    uij(3, i) = 1;
                    fj(i) = 1;
                % Assign samples 164-176 to cluster 4 (with supervision)
                elseif i >= 164 && i <= 176
                    uij(4, i) = 1;
                    fj(i) = 1;
                % Assign samples 177-185 to cluster 5 (with supervision)
                elseif i >= 177 && i <= 185
                    uij(5, i) = 1;
                    fj(i) = 1;
                % Assign samples 186-206 to cluster 6 (with supervision)
                elseif i >= 186 && i <= 206
                    uij(6, i) = 1;
                    fj(i) = 1;
                end
            end
        end

    % ------------------------------ seeds Dataset ------------------------------
    case 'seeds'
        for j = 1:num_clusters
            for i = 1:num_data
                % Assign samples 1-35 to cluster 1 (with supervision)
                if i <= 35
                    uij(1, i) = 1;
                    fj(i) = 1;
                % Assign samples 71-106 to cluster 2 (with supervision)
                elseif i >= 71 && i <= 106
                    uij(2, i) = 1;
                    fj(i) = 1;
                % Assign samples 141-176 to cluster 3 (with supervision)
                elseif i >= 141 && i <= 176
                    uij(3, i) = 1;
                    fj(i) = 1;
                end
            end
        end

    % ------------------------------ hepta Dataset ------------------------------
    case 'hepta'
        for j = 1:num_clusters
            for i = 1:num_data
                % Assign samples 1-20 to cluster 1 (with supervision)
                if i <= 20
                    uij(1, i) = 1;
                    fj(i) = 1;
                % Assign samples 33-53 to cluster 2 (with supervision)
                elseif i >= 33 && i <= 53
                    uij(2, i) = 1;
                    fj(i) = 1;
                % Assign samples 63-83 to cluster 3 (with supervision)
                elseif i >= 63 && i <= 83
                    uij(3, i) = 1;
                    fj(i) = 1;
                % Assign samples 93-113 to cluster 4 (with supervision)
                elseif i >= 93 && i <= 1
                                    % Assign samples 93-113 to cluster 4 (with supervision)
                elseif i >= 93 && i <= 113
                    uij(4, i) = 1;
                    fj(i) = 1;
                % Assign samples 123-143 to cluster 5 (with supervision)
                elseif i >= 123 && i <= 143
                    uij(5, i) = 1;
                    fj(i) = 1;
                % Assign samples 153-173 to cluster 6 (with supervision)
                elseif i >= 153 && i <= 173
                    uij(6, i) = 1;
                    fj(i) = 1;
                % Assign samples 183-203 to cluster 7 (with supervision)
                elseif i >= 183 && i <= 203
                    uij(7, i) = 1;
                    fj(i) = 1;
                end
            end
        end

    % ------------------------------ tetra Dataset ------------------------------
    case 'tetra'
        for j = 1:num_clusters
            for i = 1:num_data
                % Assign samples 1-50 to cluster 1 (with supervision)
                if i <= 50
                    uij(1, i) = 1;
                    fj(i) = 1;
                % Assign samples 101-150 to cluster 2 (with supervision)
                elseif i >= 101 && i <= 150
                    uij(2, i) = 1;
                    fj(i) = 1;
                % Assign samples 201-250 to cluster 3 (with supervision)
                elseif i >= 201 && i <= 250
                    uij(3, i) = 1;
                    fj(i) = 1;
                % Assign samples 301-350 to cluster 4 (with supervision)
                elseif i >= 301 && i <= 350
                    uij(4, i) = 1;
                    fj(i) = 1;
                end
            end
        end

    % ------------------------------ 2sp2glob Dataset ------------------------------
    case '2sp2glob'
        for j = 1:num_clusters
            for i = 1:num_data
                % Assign samples 1-250 to cluster 1 (with supervision)
                if i <= 250
                    uij(1, i) = 1;
                    fj(i) = 1;
                % Assign samples 1001-1250 to cluster 2 (with supervision)
                elseif i >= 1001 && i <= 1250
                    uij(2, i) = 1;
                    fj(i) = 1;
                % Assign samples 1701-1800 to cluster 3 (with supervision)
                elseif i >= 1701 && i <= 1800
                    uij(3, i) = 1;
                    fj(i) = 1;
                % Assign samples 1901-2000 to cluster 3 (with supervision)
                elseif i >= 1901 && i <= 2000
                    uij(3, i) = 1;
                    fj(i) = 1;
                end
            end
        end

    % ------------------------------ longsquare Dataset ------------------------------
    case 'longsquare'
        for j = 1:num_clusters
            for i = 1:num_data
                % Assign samples 150-200 to cluster 1 (with supervision)
                if i >= 150 && i <= 200
                    uij(1, i) = 1;
                    fj(i) = 1;
                % Assign samples 301-350 to cluster 2 (with supervision)
                elseif i >= 301 && i <= 350
                    uij(2, i) = 1;
                    fj(i) = 1;
                % Assign samples 451-500 to cluster 3 (with supervision)
                elseif i >= 451 && i <= 500
                    uij(3, i) = 1;
                    fj(i) = 1;
                % Assign samples 601-650 to cluster 4 (with supervision)
                elseif i >= 601 && i <= 650
                    uij(4, i) = 1;
                    fj(i) = 1;
                % Assign samples 751-800 to cluster 5 (with supervision)
                elseif i >= 751 && i <= 800
                    uij(5, i) = 1;
                    fj(i) = 1;
                end
            end
        end

    % ------------------------------ triangle1 Dataset ------------------------------
    case 'triangle1'
        for j = 1:num_clusters
            for i = 1:num_data
                % Assign samples 1-100 to cluster 1 (with supervision)
                if i <= 100
                    uij(1, i) = 1;
                    fj(i) = 1;
                % Assign samples 251-350 to cluster 2 (with supervision)
                elseif i >= 251 && i <= 350
                    uij(2, i) = 1;
                    fj(i) = 1;
                % Assign samples 501-600 to cluster 3 (with supervision) - fixed index typo
                elseif i >= 501 && i <= 600
                    uij(3, i) = 1;
                    fj(i) = 1;
                % Assign samples 751-850 to cluster 4 (with supervision)
                elseif i >= 751 && i <= 850
                    uij(4, i) = 1;
                    fj(i) = 1;
                end
            end
        end

    % ------------------------------ yeast Dataset ------------------------------
    case 'yeast'
        for j = 1:num_clusters
            for i = 1:num_data
                % Assign samples 1-50 to cluster 1 (with supervision)
                if i <= 50
                    uij(1, i) = 1;
                    fj(i) = 1;
                % Assign samples 464-514 to cluster 2 (with supervision)
                elseif i >= 464 && i <= 514
                    uij(2, i) = 1;
                    fj(i) = 1;
                % Assign samples 519-539 to cluster 3 (with supervision)
                elseif i >= 519 && i <= 539
                    uij(3, i) = 1;
                    fj(i) = 1;
                % Assign samples 554-604 to cluster 4 (with supervision)
                elseif i >= 554 && i <= 604
                    uij(4, i) = 1;
                    fj(i) = 1;
                % Assign samples 598-628 to cluster 5 (with supervision)
                elseif i >= 598 && i <= 628
                    uij(5, i) = 1;
                    fj(i) = 1;
                % Assign samples 649-709 to cluster 6 (with supervision)
                elseif i >= 649 && i <= 709
                    uij(6, i) = 1;
                    fj(i) = 1;
                % Assign samples 812-912 to cluster 7 (with supervision)
                elseif i >= 812 && i <= 912
                    uij(7, i) = 1;
                    fj(i) = 1;
                % Assign samples 1056-1106 to cluster 8 (with supervision)
                elseif i >= 1056 && i <= 1106
                    uij(8, i) = 1;
                    fj(i) = 1;
                end
            end
        end

    % ------------------------------ chainlink Dataset ------------------------------
    case 'chainlink'
        for j = 1:num_clusters
            for i = 1:num_data
                % Assign samples 1-200 to cluster 1 (with supervision)
                if i <= 200
                    uij(1, i) = 1;
                    fj(i) = 1;
                % Assign samples 501-700 to cluster 2 (with supervision)
                elseif i >= 501 && i <= 700
                    uij(2, i) = 1;
                    fj(i) = 1;
                end
            end
        end

    % ------------------------------ circle Dataset ------------------------------
    case 'circle'
        for j = 1:num_clusters
            for i = 1:num_data
                % Assign samples 1-400 to cluster 1 (with supervision)
                if i <= 400
                    uij(1, i) = 1;
                    fj(i) = 1;
                % Assign samples 522-922 to cluster 2 (with supervision)
                elseif i >= 522 && i <= 922
                    uij(2, i) = 1;
                    fj(i) = 1;
                end
            end
        end

    % ------------------------------ zelnik6 Dataset ------------------------------
    case 'zelnik6'
        for j = 1:num_clusters
            for i = 1:num_data
                % Assign samples 1-40 to cluster 1 (with supervision)
                if i <= 40
                    uij(1, i) = 1;
                    fj(i) = 1;
                % Assign samples 83-123 to cluster 2 (with supervision)
                elseif i >= 83 && i <= 123
                    uij(2, i) = 1;
                    fj(i) = 1;
                % Assign samples 183-223 to cluster 3 (with supervision)
                elseif i >= 183 && i <= 223
                    uij(3, i) = 1;
                    fj(i) = 1;
                end
            end
        end

    % ------------------------------ zelnik1 Dataset ------------------------------
    case 'zelnik1'
        for j = 1:num_clusters
            for i = 1:num_data
                % Assign samples 1-40 to cluster 1 (with supervision)
                if i <= 40
                    uij(1, i) = 1;
                    fj(i) = 1;
                % Assign samples 62-112 to cluster 2 (with supervision)
                elseif i >= 62 && i <= 112
                    uij(2, i) = 1;
                    fj(i) = 1;
                % Assign samples 201-286 to cluster 3 (with supervision)
                elseif i >= 201 && i <= 286
                    uij(3, i) = 1;
                    fj(i) = 1;
                end
            end
        end

    % ------------------------------ DS-577 Dataset ------------------------------
    case 'DS-577'
        for j = 1:num_clusters
            for i = 1:num_data
                % Assign samples 1-70 to cluster 1 (with supervision)
                if i <= 70
                    uij(1, i) = 1;
                    fj(i) = 1;
                % Assign samples 197-267 to cluster 2 (with supervision)
                elseif i >= 197 && i <= 267
                    uij(2, i) = 1;
                    fj(i) = 1;
                % Assign samples 397-467 to cluster 3 (with supervision)
                elseif i >= 397 && i <= 467
                    uij(3, i) = 1;
                    fj(i) = 1;
                end
            end
        end

    % ------------------------------ 2dnormals Dataset ------------------------------
    case '2dnormals'
        for j = 1:num_clusters
            for i = 1:num_data
                % Assign samples 1-200 to cluster 1 (with supervision)
                if i <= 200
                    uij(1, i) = 1;
                    fj(i) = 1;
                % Assign samples 519-619 to cluster 2 (with supervision)
                elseif i >= 519 && i <= 619
                    uij(2, i) = 1;
                    fj(i) = 1;
                end
            end
        end

    % ------------------------------ unbalance Dataset ------------------------------
    case 'unbalance'
        for j = 1:num_clusters
            for i = 1:num_data
                % Assign samples 1-300 to cluster 1 (with supervision)
                if i <= 300
                    uij(1, i) = 1;
                    fj(i) = 1;
                % Assign samples 2001-2050 to cluster 2 (with supervision)
                elseif i >= 2001 && i <= 2050
                    uij(2, i) = 1;
                    fj(i) = 1;
                % Assign samples 2101-2150 to cluster 3 (with supervision)
                elseif i >= 2101 && i <= 2150
                    uij(3, i) = 1;
                    fj(i) = 1;
                % Assign samples 2201-2250 to cluster 4 (with supervision)
                elseif i >= 2201 && i <= 2250
                    uij(4, i) = 1;
                    fj(i) = 1;
                % Assign samples 2301-2350 to cluster 5 (with supervision)
                elseif i >= 2301 && i <= 2350
                    uij(5, i) = 1;
                    fj(i) = 1;
                % Assign samples 2401-3000 to cluster 6 (with supervision)
                elseif i >= 2401 && i <= 3000
                    uij(6, i) = 1;
                    fj(i) = 1;
                % Assign samples 4401-4450 to cluster 7 (with supervision)
                elseif i >= 4401 && i <= 4450
                    uij(7, i) = 1;
                    fj(i) = 1;
                % Assign samples 4501-5000 to cluster 8 (with supervision)
                elseif i >= 4501 && i <= 5000
                    uij(8, i) = 1;
                    fj(i) = 1;
                end
            end
        end

    % ------------------------------ wdbc Dataset ------------------------------
    case 'wdbc'
        for j = 1:num_clusters
            for i = 1:num_data
                % Assign samples 1-120 to cluster 1 (with supervision)
                if i <= 120
                    uij(1, i) = 1;
                    fj(i) = 1;
                % Assign samples 213-333 to cluster 2 (with supervision)
                elseif i >= 213 && i <= 333
                    uij(2, i) = 1;
                    fj(i) = 1;
                end
            end
        end

    % ------------------------------ blobs Dataset ------------------------------
    case 'blobs'
        for j = 1:num_clusters
            for i = 1:num_data
                % Assign samples 1-30 to cluster 1 (with supervision)
                if i <= 30
                    uij(1, i) = 1;
                    fj(i) = 1;
                % Assign samples 101-130 to cluster 2 (with supervision)
                elseif i >= 101 && i <= 130
                    uij(2, i) = 1;
                    fj(i) = 1;
                % Assign samples 201-230 to cluster 3 (with supervision)
                elseif i >= 201 && i <= 230
                    uij(3, i) = 1;
                    fj(i) = 1;
                end
            end
        end

    % ------------------------------ vehicl Dataset ------------------------------
    case 'vehicl'
        for j = 1:num_clusters
            for i = 1:num_data
                % Assign samples 1-80 to cluster 1 (with supervision)
                if i <= 80
                    uij(1, i) = 1;
                    fj(i) = 1;
                                % Assign samples 197-277 to cluster 2 (with supervision)
                elseif i >= 197 && i <= 277
                    uij(2, i) = 1;
                    fj(i) = 1;
                % Assign samples 391-461 to cluster 3 (with supervision)
                elseif i >= 391 && i <= 461
                    uij(3, i) = 1;
                    fj(i) = 1;
                % Assign samples 574-644 to cluster 4 (with supervision)
                elseif i >= 574 && i <= 644
                    uij(4, i) = 1;
                    fj(i) = 1;
                end
            end
        end

    % ------------------------------ atom Dataset ------------------------------
    case 'atom'
        for j = 1:num_clusters
            for i = 1:num_data
                % Assign samples 1-150 to cluster 1 (with supervision)
                if i <= 150
                    uij(1, i) = 1;
                    fj(i) = 1;
                % Assign samples 401-550 to cluster 2 (with supervision)
                elseif i >= 401 && i <= 550
                    uij(2, i) = 1;
                    fj(i) = 1;
                end
            end
        end

    % ------------------------------ t7 Dataset ------------------------------
    case 't7'
        for j = 1:num_clusters
            for i = 1:num_data
                % Assign samples 1-300 to cluster 1 (with supervision)
                if i <= 300
                    uij(1, i) = 1;
                    fj(i) = 1;
                % Assign samples 1863-2163 to cluster 2 (with supervision)
                elseif i >= 1863 && i <= 2163
                    uij(2, i) = 1;
                    fj(i) = 1;
                % Assign samples 2122-2422 to cluster 3 (with supervision)
                elseif i >= 2122 && i <= 2422
                    uij(3, i) = 1;
                    fj(i) = 1;
                % Assign samples 2735-3035 to cluster 4 (with supervision)
                elseif i >= 2735 && i <= 3035
                    uij(4, i) = 1;
                    fj(i) = 1;
                % Assign samples 3263-3563 to cluster 5 (with supervision)
                elseif i >= 3263 && i <= 3563
                    uij(5, i) = 1;
                    fj(i) = 1;
                % Assign samples 3535-3835 to cluster 6 (with supervision)
                elseif i >= 3535 && i <= 3835
                    uij(6, i) = 1;
                    fj(i) = 1;
                % Assign samples 3839-4139 to cluster 7 (with supervision)
                elseif i >= 3839 && i <= 4139
                    uij(7, i) = 1;
                    fj(i) = 1;
                % Assign samples 6295-6595 to cluster 8 (with supervision)
                elseif i >= 6295 && i <= 6595
                    uij(8, i) = 1;
                    fj(i) = 1;
                % Assign samples 7180-7480 to cluster 9 (with supervision)
                elseif i >= 7180 && i <= 7480
                    uij(9, i) = 1;
                    fj(i) = 1;
                end
            end
        end

    % ------------------------------ am128 Dataset ------------------------------
    case 'am128'
        for j = 1:num_clusters
            for i = 1:num_data
                % Assign samples 301-360 to cluster 1 (with supervision)
                if i >= 301 && i <= 360
                    uij(1, i) = 1;
                    fj(i) = 1;
                % Assign samples 550-610 to cluster 2 (with supervision)
                elseif i >= 550 && i <= 610
                    uij(2, i) = 1;
                    fj(i) = 1;
                % Assign samples 640-684 to cluster 3 (with supervision)
                elseif i >= 640 && i <= 684
                    uij(3, i) = 1;
                    fj(i) = 1;
                % Assign samples 720-780 to cluster 4 (with supervision)
                elseif i >= 720 && i <= 780
                    uij(4, i) = 1;
                    fj(i) = 1;
                % Assign samples 787-804 to cluster 5 (with supervision)
                elseif i >= 787 && i <= 804
                    uij(5, i) = 1;
                    fj(i) = 1;
                end
            end
        end

    % ------------------------------ cuboids Dataset ------------------------------
    case 'cuboids'
        for j = 1:num_clusters
            for i = 1:num_data
                % Assign samples 40-140 to cluster 1 (with supervision)
                if i >= 40 && i <= 140
                    uij(1, i) = 1;
                    fj(i) = 1;
                % Assign samples 360-460 to cluster 2 (with supervision)
                elseif i >= 360 && i <= 460
                    uij(2, i) = 1;
                    fj(i) = 1;
                % Assign samples 640-740 to cluster 3 (with supervision)
                elseif i >= 640 && i <= 740
                    uij(3, i) = 1;
                    fj(i) = 1;
                % Assign samples 900-1000 to cluster 4 (with supervision)
                elseif i >= 900 && i <= 1000
                    uij(4, i) = 1;
                    fj(i) = 1;
                end
            end
        end

    % ------------------------------ hypercube Dataset ------------------------------
    case 'hypercube'
        for j = 1:num_clusters
            for i = 1:num_data
                % Assign samples 1-40 to cluster 1 (with supervision)
                if i >= 1 && i <= 40
                    uij(1, i) = 1;
                    fj(i) = 1;
                % Assign samples 101-140 to cluster 2 (with supervision)
                elseif i >= 101 && i <= 140
                    uij(2, i) = 1;
                    fj(i) = 1;
                % Assign samples 201-240 to cluster 3 (with supervision)
                elseif i >= 201 && i <= 240
                    uij(3, i) = 1;
                    fj(i) = 1;
                % Assign samples 301-340 to cluster 4 (with supervision)
                elseif i >= 301 && i <= 340
                    uij(4, i) = 1;
                    fj(i) = 1;
                % Assign samples 401-440 to cluster 5 (with supervision)
                elseif i >= 401 && i <= 440
                    uij(5, i) = 1;
                    fj(i) = 1;
                % Assign samples 501-540 to cluster 6 (with supervision)
                elseif i >= 501 && i <= 540
                    uij(6, i) = 1;
                    fj(i) = 1;
                % Assign samples 601-640 to cluster 7 (with supervision)
                elseif i >= 601 && i <= 640
                    uij(7, i) = 1;
                    fj(i) = 1;
                % Assign samples 701-740 to cluster 8 (with supervision)
                elseif i >= 701 && i <= 740
                    uij(8, i) = 1;
                    fj(i) = 1;
                end
            end
        end

    % ------------------------------ 3MC Dataset ------------------------------
    case '3MC'
        for j = 1:num_clusters
            for i = 1:num_data
                % Assign samples 1-40 to cluster 1 (with supervision)
                if i >= 1 && i <= 40
                    uij(1, i) = 1;
                    fj(i) = 1;
                % Assign samples 121-160 to cluster 2 (with supervision)
                elseif i >= 121 && i <= 160
                    uij(2, i) = 1;
                    fj(i) = 1;
                % Assign samples 291-330 to cluster 3 (with supervision)
                elseif i >= 291 && i <= 330
                    uij(3, i) = 1;
                    fj(i) = 1;
                end
            end
        end

    % ------------------------------ ds4c2sc8 Dataset ------------------------------
    case 'ds4c2sc8'
        for j = 1:num_clusters
            for i = 1:num_data
                % Assign samples 1-30 to cluster 1 (with supervision)
                if i >= 1 && i <= 30
                    uij(1, i) = 1;
                    fj(i) = 1;
                % Assign samples 41-70 to cluster 2 (with supervision)
                elseif i >= 41 && i <= 70
                    uij(2, i) = 1;
                    fj(i) = 1;
                % Assign samples 123-152 to cluster 3 (with supervision)
                elseif i >= 123 && i <= 152
                    uij(3, i) = 1;
                    fj(i) = 1;
                % Assign samples 175-204 to cluster 4 (with supervision)
                elseif i >= 175 && i <= 204
                    uij(4, i) = 1;
                    fj(i) = 1;
                % Assign samples 228-257 to cluster 5 (with supervision)
                elseif i >= 228 && i <= 257
                    uij(5, i) = 1;
                    fj(i) = 1;
                % Assign samples 297-326 to cluster 6 (with supervision)
                elseif i >= 297 && i <= 326
                    uij(6, i) = 1;
                    fj(i) = 1;
                % Assign samples 367-396 to cluster 7 (with supervision)
                elseif i >= 367 && i <= 396
                    uij(7, i) = 1;
                    fj(i) = 1;
                % Assign samples 429-458 to cluster 8 (with supervision)
                elseif i >= 429 && i <= 458
                    uij(8, i) = 1;
                    fj(i) = 1;
                end
            end
        end

    % ------------------------------ xor Dataset ------------------------------
    case 'xor'
        for j = 1:num_clusters
            for i = 1:num_data
                % Assign samples 101-200 to cluster 1 (with supervision)
                if i >= 101 && i <= 200
                    uij(1, i) = 1;
                    fj(i) = 1;
                % Assign samples 329-428 to cluster 2 (with supervision)
                elseif i >= 329 && i <= 428
                    uij(2, i) = 1;
                    fj(i) = 1;
                % Assign samples 524-623 to cluster 3 (with supervision)
                elseif i >= 524 && i <= 623
                    uij(3, i) = 1;
                    fj(i) = 1;
                % Assign samples 825-924 to cluster 4 (with supervision)
                elseif i >= 825 && i <= 924
                    uij(4, i) = 1;
                    fj(i) = 1;
                end
            end
        end

    % ------------------------------ vertebral_column Dataset ------------------------------
    case 'vertebral_column'
        for j = 1:num_clusters
            for i = 1:num_data
                % Assign samples 11-50 to cluster 1 (with supervision)
                if i >= 11 && i <= 50
                    uij(1, i) = 1;
                    fj(i) = 1;
                % Assign samples 61-100 to cluster 2 (with supervision)
                elseif i >= 61 && i <= 100
                    uij(2, i) = 1;
                    fj(i) = 1;
                % Assign samples 221-260 to cluster 3 (with supervision)
                elseif i >= 221 && i <= 260
                    uij(3, i) = 1;
                    fj(i) = 1;
                end
            end
        end

    % ------------------------------ 2sp2glob(2) Dataset ------------------------------
    case '2sp2glob(2)'
        for j = 1:num_clusters
            for i = 1:num_data
                % Assign samples 150-249 to cluster 1 (with supervision)
                if i >= 150 && i <= 249
                    uij(1, i) = 1;
                    fj(i) = 1;
                % Assign samples 596-695 to cluster 2 (with supervision)
                elseif i >= 596 && i <= 695
                    uij(2, i) = 1;
                    fj(i) = 1;
                % Assign samples 1267-1366 to cluster 3 (with supervision)
                elseif i >= 1267 && i <= 1366
                    uij(3, i) = 1;
                    fj(i) = 1;
                % Assign samples 1575-1674 to cluster 4 (with supervision)
                elseif i >= 1575 && i <= 1674
                    uij(4, i) = 1;
                    fj(i) = 1;
                end
            end
        end

    % ------------------------------ Yale Dataset ------------------------------
    case 'Yale'
        for j = 1:num_clusters
            for i = 1:num_data
                % Assign samples 1-4 to cluster 1 (with supervision)
                if i >= 1 && i <= 4
                    uij(1, i) = 1;
                    fj(i) = 1;
                % Assign samples 12-15 to cluster 2 (with supervision)
                elseif i >= 12 && i <= 15
                    uij(2, i) = 1;
                    fj(i) = 1;
                % Assign samples 23-26 to cluster 3 (with supervision)
                elseif i >= 23 && i <= 26
                    uij(3, i) = 1;
                    fj(i) = 1;
                % Assign samples 34-37 to cluster 4 (with supervision)
                elseif i >= 34 && i <= 37
                    uij(4, i) = 1;
                    fj(i) = 1;
                % Assign samples 45-48 to cluster 5 (with supervision)
                elseif i >= 45 && i <= 48
                    uij(5, i) = 1;
                    fj(i) = 1;
                % Assign samples 56-59 to cluster 6 (with supervision)
                elseif i >= 56 && i <= 59
                    uij(6, i) = 1;
                    fj(i) = 1;
                % Assign samples 67-70 to cluster 7 (with supervision)
                elseif i >= 67 && i <= 70
                    uij(7, i) = 1;
                    fj(i) = 1;
                % Assign samples 78-81 to cluster 8 (with supervision)
                elseif i >= 78 && i <= 81
                    uij(8, i) = 1;
                    fj(i) = 1;
                % Assign samples 89-92 to cluster 9 (with supervision)
                elseif i >= 89 && i <= 92
                    uij(9, i) = 1;
                    fj(i) = 1;
                % Assign samples 99-102 to cluster 10 (with supervision)
                elseif i >= 99 && i <= 102
                    uij(10, i) = 1;
                    fj(i) = 1;
                % Assign samples 111-114 to cluster 11 (with supervision)
                elseif i >= 111 && i <= 114
                    uij(11, i) = 1;
                    fj(i) = 1;
                % Assign samples 133-136 to cluster 13 (with supervision)
                elseif i >= 133 && i <= 136
                    uij(13, i) = 1;
                    fj(i) = 1;
                % Assign samples 144-147 to cluster 14 (with supervision)
                elseif i >= 144 && i <= 147
                    uij(14, i) = 1;
                    fj(i) = 1;
                % Assign samples 155-158 to cluster 15 (with supervision)
                elseif i >= 155 && i <= 158
                    uij(15, i) = 1;
                    fj(i) = 1;
                end
            end
        end

    % Handle unsupported datasets
    otherwise
        error('Sample name is undefined or not supported');
end
end