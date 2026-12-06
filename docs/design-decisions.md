This is a file where i will write my design decisions. 

1. now the frist decision is that I would run this application with only 1 container. The reason for this is because the application is meant to display a dashboard of healthy services, the issue with multiple containers is that each old holds its own memory when running the checks , this could cause conflicting statuses , so in order to maintain consistency we are going to have only 1 container

2. the second desgin decision is that i will run this in a public subnets and use security groups and a load balancer to lock down my public subnet, as opposed to using a private subnets to avoid cost for this particular project, but if it was a real work environment i would use a private subnet becuase alot of services only allow specific IP but fargate would assign a new IP everytime the container got ran again 

