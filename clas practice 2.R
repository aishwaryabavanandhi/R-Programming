s=c("aa","bb","cc","dd","ee")
s[c(-2,-3)]


names(v)=c("first","last")
v




x<-1:8
dim(x)<-c(2,4)
x

A=matrix(c(2,4,3,1,5,7),nrow=2,ncol=3,byrow=T)
A
A<-matrix(c(2,4,3,1,5,7),2,3,byrow=T)
A

A[,c(1:3)]

t(A)
c(A)


x=array(c(T,F),dim=c(1))
print(x)

z=array(1:64,dim=c(4,4,4,4))
dim(z)
print(z)


x <- c(1:4)
y <- FALSE
z <- matrix(c(1:4), nrow = 2, ncol = 2)
mylist <- list(x, y, z)
mylist


unlist(mylist)


add<-function(a,b=10,c=5)
{
  a+b+c
}
formals(add)
add (10)


x<-10
myfun<-function(y){
  x+y
}
formals(sample_fun)
environment(my_fun)

outer <- function(x) {
  inner <- function(y) {
    x + y
  }
  inner
}

f <- outer(10)
environment(f)


#simple if
x<- -5
if(x<0)
{
  print("neg num")
}else if(x>0)
{
  print("pos num")
}else
  print("zero")

        
# Create an empty list
my_list <- list()
for (i in 1:5) {
  my_list[[i]] <- i^2   
}
my_list
