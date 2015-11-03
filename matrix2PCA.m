

[coefs,scores,variances,t2] = princomp(data);
M = scores;
scatter3(M(:,1), M(:,2), M(:,3), '*', 'red');
X= variances(Y)./variances(Y);