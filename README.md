# Debian Classroom Lab

A browser-based Debian Linux classroom powered by [v86](https://github.com/copy/v86).

Run Debian Linux directly in a web browser with individual virtual machines for students. The classroom environment is packaged using Docker for easy deployment and distribution.

---

## Requirements

Before getting started, make sure you have:

- Docker installed.
- A modern web browser.
- A computer with sufficient RAM and storage.
- Ubuntu or another Linux distribution (for building and running the Docker container).

---


## 1. Build the Docker Image

Build the Docker image:

```bash
docker build -t classroom-lab .
```

This copies the complete Debian classroom environment into your Docker image.

---

## 2. Start the Classroom Server

Run the following command to start the classroom server:

```bash
docker run -d \
  --name classroom-lab \
  -p 8080:80 \
  classroom-lab
```

### Docker Options Explained

| Option | Description |
|---|---|
| `-d` | Runs the container in the background. |
| `--name classroom-lab` | Assigns a name to the container. |
| `-p 8080:80` | Maps port 8080 to port 80 inside the container. |
| `classroom-lab` | Specifies the Docker image to run. |

---

## 3. Test the Classroom

Once the Docker container is running, open your browser on the Ubuntu computer.

**Local access:**

```text
http://localhost:8080/examples/classroom.html
```

Your Debian classroom should now load in the browser.

### Find Your Computer's IP Address

Run:

```bash
hostname -I
```

This displays the IP address of your Ubuntu computer.

For example:

```text
192.168.1.100
```

### Access from Other Devices

Students connected to the same local network can access the classroom using:

```text
http://YOUR-IP-ADDRESS:8080/examples/classroom.html
```

For example:

```text
http://192.168.1.100:8080/examples/classroom.html
```

Replace `YOUR-IP-ADDRESS` with your Ubuntu computer's actual IP address.

**Note:** Make sure your firewall allows incoming connections on port `8080`.

---

## 4. Docker Container Management

Use the following commands to manage your classroom server.

### Stop the Classroom

```bash
docker stop classroom-lab
```

### Restart the Classroom

```bash
docker start classroom-lab
```

### Check Container Status

```bash
docker ps
```

### View Container Logs

```bash
docker logs classroom-lab
```

### Remove the Container

```bash
docker rm -f classroom-lab
```

**Note:** Removing the container does not automatically remove the Docker image.

To remove the image as well:

```bash
sudo docker rmi classroom-lab
```

## 5. Final Project Features

Your completed Debian Classroom Lab includes:

- **Browser-Based Debian:** Run Debian Linux directly inside a web browser.
- **Individual Virtual Machines:** Provide individual virtual machine instances for students.
- **Saved Debian Snapshot:** Use a saved Debian snapshot for faster startup.
- **Full-Screen Interface:** Access the classroom through a dedicated full-screen interface.
- **Docker Deployment:** Build and deploy the environment using Docker.
- **Network Access:** Allow students on the same network to access the classroom.
- **Portable Distribution:** Package the complete project into a compressed `.tar.gz` archive.
- **Easy Setup:** Rebuild and launch the classroom on another computer using Docker.

---

## 6. Important Security Reminder

The Docker image and project archive may contain the complete Debian filesystem, saved snapshots, and other project files.

Anyone receiving the archive may be able to inspect its contents.

**Do not include:**

- Real passwords.
- Confidential documents.
- Private SSH keys.
- Personal information.
- Sensitive student information.
- Other confidential files.

Always review the project directory before distributing the archive.

---

## You're Done! 🎉

Congratulations! Your Debian Classroom Lab is ready for deployment.

You now have a portable, browser-based Debian classroom environment that can be built, launched, and distributed using Docker.

**Happy Teaching!** 🐧