#A Docker image is ready from top to bottom so the order of the dockerfile matters.
#to start its the FROM which is the base image that we are going to use. 

FROM golang:1.26

# the next part of the dockerfile is the WORKDIR which is the directory where we are going to work in . 

WORKDIR /app

# the next part of the dockerfile is the COPY which is going to copy the files from our local machine to the docker image.
COPY app .

# the next part of the dockerfile is the RUN which is going to run the command to build out the application.
RUN go build -o gatus .
# the next part of the dockerfile is the ENV which is going to set the environment variable for the application.
# this sets the path to the configuration file for the application. 
ENV GATUS_CONFIG_PATH=/app/config.yaml
# the next part of the dockerfile is the EXPOSE which is going to expose the port that the application is going to run on.
EXPOSE 8080
# the next part of the dockerfile is the CMD which is going to run the command to start the application.

CMD ["/app/gatus"]
