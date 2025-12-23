x <- 0 + 1i
is.complex(x)
y <- as.logical(x)
is.logical(y)

grade<-factor(c("b"  ,"a","c","a"),
              levels = c("c","b","a"),
              ordered = TRUE)
    levels(grade)
    
x=c(2,3,5)
x=as.integer(2,3,5)
print(class(x))  #creating vector using c

x=c(16/31)
x=as.integer(x)
print(class(x)) 

as.integer(16/3541)
# 0

n=c(2.3,3.4,5.1)
s=c(5L,5L,6L)
c(n,s)

n=factor(c("low","medium","high"))
s=c(1,2,3,4)
c(n,s)


x=c(4L,5L,6L)
y=c(23,32,67)
x+y
x-y
x*z
resnd <- (x < y) & (y > x)
print(resnd)
res <- (x < y) | (x > y)
print(res)


a=c(TRUE,FALSE,TRUE,FALSE)
b=c(TRUE,FALSE,TRUE,TRUE)
a&b
a|b
xor(a,b)
!b


u=c(TRUE,FALSE,TRUE,FALSE)
v=c(TRUE,FALSE,TRUE,FALSE,FALSE)
union(u,v)
intersect(u,v)
setdiff(u,v)
setequal(u,v)

u=c(20,12,30)
v=c(1,2,3,4,5,6,7,8,9)
u-v
u+v
u/v
u*v



