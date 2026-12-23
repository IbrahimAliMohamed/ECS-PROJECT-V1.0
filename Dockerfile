#A Docker image is ready from top to bottom so the order of the dockerfile matters.
#to start its the FROM which is the base image that we are going to use. 
# the AS build is going to create a new stage in the dockerfile which is going to be used to build the application.
FROM golang:1.26 AS build

# the next part of the dockerfile is the WORKDIR which is the directory where we are going to work in . 

WORKDIR /app

# the next part of the dockerfile is the COPY which is going to copy the files from our local machine to the docker image.
COPY app .

# the next part of the dockerfile is the RUN which is going to run the command to build out the application.
#i had to add the CGO_ENABLED=0 to the command because the distroless image does not have the C libraries that are needed to run the application.

RUN CGO_ENABLED=0 go build -o gatus .

# this is the final stage of the dockerfile , its distroless which is a minimal base image , no package manager, but it also include the CA certificates. 
FROM gcr.io/distroless/static-debian13:nonroot
# the next part of the dockerfile is the COPY which is going to copy the files from the build stage to the final image.
COPY --from=build /app/gatus /app/gatus
#  the next part of the dockerfile is the COPY which is going to copy the configuration file from the build stage to the final image.
COPY --from=build /app/config.yaml /app/config.yaml
# the next part of the dockerfile is the USER which is going to set the user that the application is going to run as. 65532 is the ID for non-root user in distroless images. This is a security best practice to avoid running the application as root.

USER 65532:65532

# the next part of the dockerfile is the ENV which is going to set the environment variable for the application.
# this sets the path to the configuration file for the application. 
ENV GATUS_CONFIG_PATH=/app/config.yaml
# the next part of the dockerfile is the EXPOSE which is going to expose the port that the application is going to run on.
EXPOSE 8080
# the next part of the dockerfile is the CMD which is going to run the command to start the application.

CMD ["/app/gatus"]
