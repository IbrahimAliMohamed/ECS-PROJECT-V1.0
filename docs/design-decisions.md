This is a file where i will write my design decisions. 

1. now the frist decision is that I would run this application with only 1 container. The reason for this is because the application is meant to display a dashboard of healthy services, the issue with multiple containers is that each old holds its own memory when running the checks , this could cause conflicting statuses , so in order to maintain consistency we are going to have only 1 container

2. the second desgin decision is that i will run this in a public subnets and use security groups and a load balancer to lock down my public subnet, as opposed to using a private subnets to avoid cost for this particular project, but if it was a real work environment i would use a private subnet becuase alot of services only allow specific IP but fargate would assign a new IP everytime the container got ran again 

3. the next design decision is to have a load balancer and 2 availability zones , this is to portect the app from going down and not being available anymore, the thing is becuase we are going to only have 1 container , if one goes down in one availability zone , a new container will get created in the new availability zone but it does take a bit of time so there will be a little but of down time

4. IP planning is the next decision, im just going to go with the basic default 10.0.0.0/16 just for ease as this is a personal project but i understand that if i wanted to connect this with another vpc this could be too basic and could have some overlapp considering that its commonly used as a ip range for a vpc , now for my subnets i undertsand that my task needs an ip , my load balancer needs 8 , and aws reserves 5 ips as well so i will used 10.0.1.0/27 and 10.0.2.0/27 , these dont overlapp and give me enough ips for my subnets and leave enough in the vpc for other things 

5.Security groups:
ALB: inbound 443 and 80 from anywhere; outbound 8080 to the task security group.
Task: inbound 8080 from the ALB security group only; outbound at least 443 (or all outbound; Ibrahim's call).


6. I'm going to buy my domain from Route 53 for simplicity sake , it will create my hosted zone for me as well 

7. Now this hosted zone has to live outside my terraform destory, and has to be a data source , thats because the steps are that the registrar assigns 4 name servers for each hosted zone , if i destoryed my hosted zone the registration still would point to the same hosted zone, and then upon the re creation it would create a new hosted zone with another 4 name servers , i would have to manually change the registration which would cause issues with cache 

8. Gatus has a built in health check already so /health will return UP , and the alb should return status code 200

9. so since the gatus application gets its config from a config.yaml file , im going to bake that into the image instead of having it live somewhere else outside the container which would add more potential for things breaking and it would cause more tracking issues, whereas if its all in one place it can be tracked easier , and if i need to do updates to the config i can do those easily with pipelines , i'll also use environment variables for my secrets to keep things secure

10. im going to go with a distroless container image because its very light but still contains some important components that i need such as , ca certificats, time zone data, and non root user

11. for the IAM roles Im going to have a task excution role for these jobs, Pulling your image from ECR
Sending your container's logs to CloudWatch
Reading your Slack webhook secret from Secrets Manager, so ECS can pass it in when the container starts

12. The next decision is what size of fargat im going to use , im going to with the smallest one because gatus only uses 30mb of memory which is very small and leaves me alot of memory space on the smallest version, and the actual thing its running is simple so the cpu should be enough , the catch to making the decision to use container memory is that if you want to scale you cant scale horizontally because that creates new containers, and scaling vertically is difficult because it doesnt happen on the fly it requires a new version of the task, i would be able to monitor if I need more memory if my ecs keeps crashing and restarting , and if i need more cpu if my site is very slow at loading 

13. the state bucket lives outside the destroy cycle, is created whichever way you choose, and is versioned, private and locked.