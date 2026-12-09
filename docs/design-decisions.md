This is a file where i will write my design decisions. 

1. now the frist decision is that I would run this application with only 1 container. The reason for this is because the application is meant to display a dashboard of healthy services, the issue with multiple containers is that each old holds its own memory when running the checks , this could cause conflicting statuses , so in order to maintain consistency we are going to have only 1 container

2. the second desgin decision is that i will run this in a public subnets and use security groups and a load balancer to lock down my public subnet, as opposed to using a private subnets to avoid cost for this particular project, but if it was a real work environment i would use a private subnet becuase alot of services only allow specific IP but fargate would assign a new IP everytime the container got ran again 

3. the next design decision is to have a load balancer and 2 availability zones , this is to portect the app from going down and not being available anymore, the thing is becuase we are going to only have 1 container , if one goes down in one availability zone , a new container will get created in the new availability zone but it does take a bit of time so there will be a little but of down time

4. IP planning is the next decision, im just going to go with the basic default 10.0.0.0/16 just for ease as this is a personal project but i understand that if i wanted to connect this with another vpc this could be too basic and could have some overlapp considering that its commonly used as a ip range for a vpc , now for my subnets i undertsand that my task needs an ip , my load balancer needs 8 , and aws reserves 5 ips as well so i will used 10.0.1.0/27 and 10.0.2.0/27 , these dont overlapp and give me enough ips for my subnets and leave enough in the vpc for other things 


6. I'm going to buy my domain from Route 53 for simplicity sake , it will create my hosted zone for me as well 

7. Now this hosted zone has to live outside my terraform destory, and has to be a data source , thats because the steps are that the registrar assigns 4 name servers for each hosted zone , if i destoryed my hosted zone the registration still would point to the same hosted zone, and then upon the re creation it would create a new hosted zone with another 4 name servers , i would have to manually change the registration which would cause issues with cache 

8. 