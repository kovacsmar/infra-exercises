# Exercise 3

## Requirements

You will be given a simple go  rest_1.0.zip that provides a REST endpoint `/hello-world`.
This endpoint returns a simple message in form of JSON.

```JSON
{
  "message": "Hello World"
}
```

This simple app is a dependency for an imaginary developer to work on his own tasks locally.
Since we do work with kubernetes, your task is to show proficiency with said technology and provide a code that is deployable without any issues on a minikube cluster so that said developer can deploy the application out of the box as a kubernetes service locally.
Ultimately you should be able to call a localhost URI that will return expected JSON response.
Said developer is not well versed in managing kubernetes, but understands basics enough to be able to write his own manifests and deploy them, as long as he has access to k8s cluster. It this case minikube for a local development.
Therefore there are bonus points for:

- basic documentation
- if you automate minikube provisioning for the developer
- if you automate deployment of said REST service into k8s cluster so that the
  said developer can run this service in minikube anytime he needs to and can focus
  on his work
- checks for required tooling
- using local registry instead of remote (cost savings)

Tooling is up to you, only requirement is that the service is deployed on minikube and accessible from localhost URI. Feel free to use whatever will make the task easier for you and for the developer. But make sure it is common enough to be usable on most of operating systems.

## Structure

```text
exercise3/
├── deployment.yaml
├── Dockerfile
├── README.md
├── rest_1.0/                   # ignored
│   ├── rest_1.0_darwin_amd64*  # ignored
│   ├── rest_1.0_darwin_arm64*  # ignored
│   ├── rest_1.0_linux_amd64*   # ignored
│   ├── rest_1.0_linux_arm64*   # ignored
│   └── rest_1.0_windows_arm64* # ignored
├── service.yaml
├── setup.bash
└── setup.ps1
```

## Usage

> [!IMPORTANT]
> I have not included the rest api files for 2 reasons
> These are compiled executables and as such it is best practice not to include them in git
> Second, they are not mine and I did not get permission to redistribute it
> This means the files `rest_1.0_linux_amd64` and `rest_1.0_linux_amd64` has
> to be manually added

1. Add the files `rest_1.0_linux_amd64` and `rest_1.0_linux_amd64` to the `rest_1.0` directory according to the above structure.
2. Make sure
   - docker
   - minikube
   - kubectl
     are installed and running/configured
3. In a separate terminal execute:
   - Linux/Mac

   ```bash
   bash setup.bash
   ```

   or alternatively make it executable:

   ```bash
    chmod u+x setup.bash
   ```

   and it can be executed:

   ```bash
    ./setup.bash
   ```

   - Windows (in powershell):

   ```ps1
    ./setup.ps1
   ```

The script will take over the terminal and you can access the api on [localhost](http://localhost:8080/hello-world) on port 8080

The script takes over the terminal because of it uses `kubectl port-forward`, if you close the terminal the api becomes inaccessible.

## Notes

These are both "Fast and Dirty" bash and powershell scripts, capable to perform this specific task.
The bash script could be made even more versatile and if I had more time I would not build the Docker image every time it run,
might consider make the port-forward a background job, but that introduces a lot of complexity, and would do it if requested by developer.

The powershell script on the other hand is a blant copy of the bash script and I tried to match the bash functionality to powershell as
I am not confident in it, and so it is as good as I could make it.
