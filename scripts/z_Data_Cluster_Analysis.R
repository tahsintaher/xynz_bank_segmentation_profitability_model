#install packages
install.packages("cluster")
library("cluster")
# imoport database
customer=read.csv("BUSINFO700_Cluster_Analysis222.csv")

#inspect database
head(customer)
summary(customer)
table(customer$Cat_Age)
prop.table(table(customer$Cat_Age))*100
hist(customer$Age)
hist(customer$Income)
hist(customer$Yield)

# CLUSTERING START with 8 Clusters ------ #
# Silhouette method - find the best number of clusters using scaled 4 scaled variables, Income and No_Trans are capped in source file

ex = customer[c("z_Tot_Prod","z_Income","z_No_Trans", "z_Age")]
set.seed(42)

K <- 2:8
km_list <- list()
sil_k <- setNames(rep(NA_real_, length(K)), K)

#silhouette avg scores calculation
for (k in 2:8) {
  set.seed(42)
  km_list[[as.character(k)]] <- kmeans(ex, centers = k, nstart = 50, iter.max = 100) 
  sil_k[as.character(k)]= mean(silhouette(km_list[[as.character(k)]]$cluster, dist(ex))[, 3])
}
round(sil_k, 4)

#silhouette avg scores plot
plot(K, sil_k,
     type = "b",
     xaxt = "n",
     xlab = "Number of Clusters",
     ylab = "Average Silhouette Score",
     ylim = c(0.25, 0.35),
     main = "Silhouette Method - Clusters")
axis(1, at = K)



#K-means with total cluster number = 8
set.seed(42)
km = kmeans(ex,centers=8, nstart = 50, iter.max = 100)

#Cluster sizes
table(km$cluster)


#Cluster quality plot
sil=silhouette(km$cluster,dist(ex))
mean(sil[ ,3])
plot(sil,
     main = "silhoutte Plot: 8",
     col = rainbow(8),
     border = NA)


#Cluster centers
km$centers

#cluster means
customer$cluster = km$cluster
aggregate(cbind(Tot_Prod,Income_Cap,No_Trans_Cap,Age,Yield_Cap,CLV_Cap)~cluster,
          data=customer,
          FUN=mean)

# CLUSTERING END with 8 clusters------ #

# CLUSTERING START with 6 clusters ------ #
# Silhouette method - find the best number of clusters using scaled 4 scaled variables, Income and No_Trans are capped in source file

# import database - before that refresh Enviroment and Plot

customer=read.csv("BUSINFO700_Cluster_Analysis222.csv")

ex = customer[c("z_Tot_Prod","z_Income","z_No_Trans", "z_Age")]
set.seed(42)

K <- 2:6
km_list <- list()
sil_k <- setNames(rep(NA_real_, length(K)), K)

#silhouette avg scores calculation
for (k in 2:6) {
  set.seed(42)
  km_list[[as.character(k)]] <- kmeans(ex, centers = k, nstart = 50, iter.max = 100) 
  sil_k[as.character(k)]= mean(silhouette(km_list[[as.character(k)]]$cluster, dist(ex))[, 3])
}
round(sil_k, 4)

#silhouette avg scores plot
plot(K, sil_k,
     type = "b",
     xaxt = "n",
     xlab = "Number of Clusters",
     ylab = "Average Silhouette Score",
     ylim = c(0.25, 0.35),
     main = "Silhouette Method - Clusters")
axis(1, at = K)

#K-means with total cluster number = 6
set.seed(42)
km = kmeans(ex,centers=6, nstart = 50, iter.max = 100)

#Cluster sizes
table(km$cluster)

#Cluster quality plot
sil=silhouette(km$cluster,dist(ex))
mean(sil[ ,3])
plot(sil,
     main = "silhoutte Plot: 6",
     col = rainbow(6),
     border = NA)

#Cluster centers
km$centers

#cluster means
customer$cluster = km$cluster
aggregate(cbind(Tot_Prod,Income_Cap,No_Trans_Cap,Age,Yield_Cap,CLV_Cap)~cluster,
          data=customer,
          FUN=mean)

# our choice is 6 clusters
# Writing CSV File with 6 clusters
customer$cluster6 <- km$cluster
table(customer$cluster6)
write.csv(customer, "customer_with_cluster6.csv", row.names = FALSE)
getwd()

# CLUSTERING END with 6 clusters ------ #

# CLUSTERING START with 4 clusters ------ #
# Silhouette method - find the best number of clusters using scaled 4 scaled variables, Income and No_Trans are capped in source file

# imoport database before that refresh Enviroemnt and Plots
customer=read.csv("BUSINFO700_Cluster_Analysis222.csv")

ex = customer[c("z_Tot_Prod","z_Income","z_No_Trans", "z_Age")]

set.seed(42)

K <- 2:4
km_list <- list()
sil_k <- setNames(rep(NA_real_, length(K)), K)

#silhouette scores calculation
for (k in 2:4) {
  set.seed(42)
  km_list[[as.character(k)]] <- kmeans(ex, centers = k, nstart = 50, iter.max = 100) 
  sil_k[as.character(k)]= mean(silhouette(km_list[[as.character(k)]]$cluster, dist(ex))[, 3])
}
round(sil_k, 4)

#silhouette scores plot
plot(K, sil_k,
     type = "b",
     xaxt = "n",
     xlab = "Number of Clusters",
     ylab = "Average Silhouette Score",
     ylim = c(0.25, 0.35),
     main = "Silhouette Method - Clusters")
axis(1, at = K)

#K-means with total cluster number = 4
set.seed(42)
km = kmeans(ex,centers=4, nstart = 50, iter.max = 100)

#Cluster sizes
table(km$cluster)


#Cluster quality
sil=silhouette(km$cluster,dist(ex))
mean(sil[ ,3])
plot(sil,
     main = "silhoutte Plot: 4",
     col = rainbow(4),
     border = NA)


#Cluster centers
km$centers

#cluster means
customer$cluster = km$cluster
aggregate(cbind(Tot_Prod,Income_Cap,No_Trans_Cap,Age,Yield_Cap,CLV_Cap)~cluster,
          data=customer,
          FUN=mean)

# CLUSTERING END with 4 clusters ------ #

