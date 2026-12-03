![Example usage of Isaac Launchable](images/IsaacLaunchableDemo_GitHub_wide.gif)

# Isaac Launchable

Isaac Launchable offers a simplified approach to trying [Isaac Lab](https://isaac-sim.github.io/IsaacLab/main/index.html) and [Isaac Sim](https://github.com/isaac-sim/IsaacSim) in a web browser.

Through this project, users can interact with Isaac Sim and Isaac Lab purely from a web browser, with one tab running Visual Studio Code for development and command execution, and another tab providing the viewer.

Launchables are provided by [NVIDIA Brev](https://developer.nvidia.com/brev), using this repo as a template. Launchables are preconfigured, fully optimized compute and software environments. They allow users to start projects without extensive setup or configuration.

Isaac Lab 3.0 no longer requires Isaac Sim. You can run Isaac Lab with or without it. Isaac Sim uses Kit, the NVIDIA Omniverse SDK. This project provides two Isaac Lab container options:

- **Kitless (default):** Runs Isaac Lab without Isaac Sim or Kit. Use the Viser viewer to view the simulation in your browser.
- **Kit:** Includes Isaac Lab and Isaac Sim. Select this option for tasks that require Isaac Sim or to run Isaac Sim directly. Use Kit App Streaming to view the simulation in your browser.

## What this project contains
The installation steps for Isaac Lab are automated via Docker, such that it can be used locally, or be deployed on services such as NVIDIA Brev and run with cloud resources.

The project includes:
- a Visual Studio Code container
- Isaac Lab 3.0.0-kitless container (default)
- optional Isaac Lab 3.0.0 container (includes Isaac Sim 6.2.0)
- standalone Isaac Sim 6.0.1 container
- an Omniverse Kit App Streaming client, based on the [web-viewer-sample](https://github.com/NVIDIA-Omniverse/web-viewer-sample) project.
- Isaac Lab's built-in [Viser visualizer](https://isaac-sim.github.io/IsaacLab/develop/source/concepts/visualization.html) for kitless runs; no separate viewer application is needed.


## Quickstart Guide
Use this guide to start Visual Studio Code with Isaac Lab. The kitless container uses the Viser browser viewer. The Kit container uses Kit App Streaming.

> [!IMPORTANT]
> This project is intended for learning purposes. It is not intended for production use.

> [!NOTE]
> Please note that Brev instances are pay-by-the-hour. To make the best use of credits, stop instances when they are not in use. Stopped instances have a smaller storage charge.

### Deploy
1. Click this Deploy Now button ->
[![ Click here to deploy.](https://brev-assets.s3.us-west-1.amazonaws.com/nv-lb-dark.svg)](https://brev.nvidia.com/launchable/deploy/now?launchableID=env-35JP2ywERLgqtD0b0MIeK1HnF46)
2. In Brev, click the Deploy Launchable button to spin up the instance.
3. Wait for the instance to be fully ready on Brev: running, built, and the setup script has completed (the first launch can take a while)
4. On the Brev instance page, scroll to the "Using Secure Links" section.
5. Click the arrow icon next to the Shareable URL.
6. Login with your NVIDIA Brev account.
7. Inside Visual Studio Code, continue with the [README.md](https://github.com/isaac-sim/isaac-launchable/blob/main/isaac-lab/vscode/README.md) instructions. A summary is provided below.
8. Now you're in the Visual Studio Code dev environment! 

### Running Isaac Sim and Isaac Lab - the quick version
In short, the commands to run Isaac Lab and Isaac Sim are similar to workstation installs, except when you need the UI. Then we add a few arguments for streaming to the normal commands.

The top-level README.md file in the dev environment contains a shortened version of the instructions below.


## Detailed Guides

### Running Isaac Sim - Detailed Guide

Requires the Kit container.

1. Run the following command: 
```
/isaac-sim/runheadless.sh
```
Note how this is similar to the workstation command for launching Isaac Sim, but uses additional arguments for streaming.

2. Wait for application to be ready. Look for the `app ready` message in the console.
3. Open a new browser tab to view the UI.
4. In this tab, paste the same address as the Visual Studio Code server, changing the end of the URL to: `/viewer`
- Example: if VSCode is at `ec2.something.amazonaws.com`, then the Isaac Sim UI can be accessed at `ec2.something.amazonaws.com/viewer`
5. After a few seconds you should see the UI in the viewer tab. The first launch may take much longer as shaders are cached.
6. On subsequent relaunches, simply refresh this tab to see the UI.

### Running Isaac Lab Commands - Detailed Guide
For the kitless container, run the upstream Cartpole training example:

```bash
cd /workspace/isaaclab
uv run isaaclab train --rl_library rsl_rl --task Isaac-Cartpole \
    physics=newton_mjwarp --viz viser --num_envs 64
```

Once Viser is ready, open `/viewer/` on the same address as VSCode. Refresh after starting a new simulation. Viser serves the scene over HTTP/WebSocket, so it works through the same Brev Secure Link without extra streaming ports. It provides scene visualization and controls, not the Isaac Sim desktop. Do not pass `--livestream` or `--viz kit` in the kitless container: those require Kit. To train without a viewer, use `--viz none`.

Viser is available at `/viser/` in **both** containers. On supported tasks, the full container can run Viser with `--viz viser`, or show the same simulation in both viewers with `--viz kit,viser --livestream 2`: open `/viewer/` for Kit and `/viser/` for Viser. The container selects installed dependencies; `physics=`, `renderer=`, and `--viz` independently select supported backends at runtime. See Isaac Lab's [visualization guide](https://isaac-sim.github.io/IsaacLab/develop/source/concepts/visualization.html) for backend compatibility.

For the Kit container:

Both GA images include `uv` and a preinstalled Python environment. Use `uv run isaaclab` in either container.

To run an Isaac Lab command, first consider if it requires the UI. If it doesn't, such as during policy training, simply run the command as normal.

If you need to see the Isaac Sim UI, append `--livestream 2 --viz kit` to the Isaac Lab command.

Let's try out the Ant walking task as a demo. We chose this task because it trains quickly.

1. Run this command to begin headless training without a viewport: 
```
cd /workspace/isaaclab
uv run isaaclab train --rl_library skrl --task Isaac-Ant --viz none
``` 
This is essentially the same command you would run for a workstation install of Isaac Lab.

2. Once the training script is complete, test the policy behavior by running: 
```
uv run isaaclab play --rl_library skrl --task Isaac-Ant --livestream 2 --viz kit
``` 
This will launch Isaac Sim. Note how we added the `--livestream 2` argument since we'll want to view the behavior using the Isaac Sim viewport.

3. Wait for application to be ready. 
- Look for a message saying `Simulation App Startup Complete` in the console.

4. Open a new tab in your browser, if you don't have a viewer tab yet.
- Example: if VSCode is hosted at `ec2.something.amazonaws.com`, then the Isaac Sim UI can be accessed at `ec2.something.amazonaws.com/viewer` - note the `/viewer` addition.
> [!NOTE]
> If you already have a viewer tab open, simply refresh it when the app is ready.
5. Wait a few seconds for the stream to start. The first launch may take much longer as shaders are cached.
6. To stop the process, press **CTRL+C** in the terminal.

> [!IMPORTANT]
> Keep only one Kit viewer tab connected at a time. You can open the Viser viewer alongside it.


### Demos
If you're new to Isaac Lab, here are some ideas to try:
- Run the [Showroom Demos](https://isaac-sim.github.io/IsaacLab/main/source/overview/showroom.html) from Isaac Lab.
- Take the introductory Isaac Lab courses: "Train Your First Robot With Isaac Lab" and "Train Your Second Robot With Isaac Lab" available [here](https://www.nvidia.com/en-us/learn/learning-path/robotics/)
- Explore the Isaac Lab [Walkthrough](https://isaac-sim.github.io/IsaacLab/main/source/setup/walkthrough/index.html)

## Creating Your Own Launchable

If you'd like a Launchable with more compute, or other custom features, you can fork this repo and / or use this repo but configure a custom Launchable for your projects.

#### Configuring a Custom Brev Launchable

These instructions describe how to create a customized Launchable, similar to the one linked at the beginning of this guide.

1. Log in to the [Brev](https://login.brev.nvidia.com/signin) website.
2. Go to the Launchables category.
3. Click the **Create Launchable** button.
4. Choose the "I don't have any code files" option.
5. Choose **VM Mode - Basic VM with Python installed**, then click Next.
6. On the next page, add a setup script. Under the *Paste Script* tab, add this code:
```bash
#!/bin/bash
# optional: if not using secure links, uncomment the following line and replace with your desired password
# export VSCODE_PASSWORD=your_password
git clone https://github.com/isaac-sim/isaac-launchable
cd isaac-launchable/isaac-lab
# Set ISAACLAB_VARIANT from the Launchable's user selection: kit or kitless.
# Kitless is the default.
./setup.sh "${ISAACLAB_VARIANT:-kitless}"
```
The selector uses `nvcr.io/nvidia/isaac-lab:3.0.0` for `kit` and `nvcr.io/nvidia/isaac-lab:3.0.0-kitless` for `kitless`. Both reuse the same VSCode Dockerfile and proxy. Running the setup again rebuilds the selected variant and removes the unused Kit viewer when switching to kitless. Stop any running training before switching containers, and copy out work you want to keep: the container's writable workspace is replaced.

If you select Kit, the setup script prepares the Isaac Sim shader cache. It then runs the Isaac Lab `create_empty.py` example with streaming enabled. Wait for both steps to finish. The first run can take several minutes. The kitless setup does not run these steps.

7. Optional step: You can add a password to the VSCode Container if you like. For our default Launchable, we use the Secure Links feature, which leverages your NVIDIA account for login (see step 10)

The VSCode container looks for a password to be set via the $VSCODE_PASSWORD environment variable. Add the following environment variable to the setup script. Replace `your_password` with your desired password, or generate it securely.
```bash
export VSCODE_PASSWORD=your_password
```

8. Click Next.
9. Under "Do you want a Jupyter Notebook experience" select "No, I don't want Jupyter".
10. Select the Secure Link tab, and add a secure link named "isaac" at port 80. 
11. Select the TCP/UDP ports tab.
12. For Kit streaming, add rules to open the following ports (kitless Viser only needs the Secure Link):
```
1024
47998
49100
```
13. Click Next.
14. Choose your desired compute.

> [!NOTE]
> GPUs with RT cores are required for Kit App Streaming. 
> The compute specs and driver versions provided also need to be compatible with [Isaac Sim](https://docs.isaacsim.omniverse.nvidia.com/latest/installation/requirements.html). The available drivers are not exposed on this Brev page currently.

> [!IMPORTANT]
> The project is not currently compatible with Crusoe instances. AWS has been tested and is used for the example launchable.
15. Choose disk storage, then click Next.
16. Enter a name, then select **Create Launchable**

Congratulations! You now have a custom launchable.

## Using This Project Locally

This project can also be used to run a containerized version of Isaac Sim and Isaac Lab.

For the Kit container, use a workstation that meets [Isaac Sim](https://docs.isaacsim.omniverse.nvidia.com/latest/installation/requirements.html)'s requirements.

1. Install the NVIDIA Container Toolkit: `sudo apt install nvidia-container-toolkit`
2. Inside the folder `isaac-lab`, select a container:
   - Kitless (default): `./setup.sh`
   - Kit: `VIEWER_ENV=localhost FORCE_WSS=false ./setup.sh kit`
3. Wait for the build to finish. The setup uses Compose's base and build overrides, plus `docker-compose.kitless.yml` when selected. It leaves the Kit container as the default for existing `docker compose up -d` users.
4. Access the VSCode instance at `localhost` in a browser.
5. Run a simulation using the instructions above, then open `http://localhost/viewer/`.

## Troubleshooting
If you run into issues or can't make the web viewer connect, the first thing to check is that all containers are running.
If using Brev, view your GPU Instance page and find the command to open a terminal on your instance.
Once you have a terminal to the instance running the containers, run `docker ps` and note if the following containers are running:
- isaac-lab-nginx-1
- vscode
- web-viewer (Kit only; kitless Viser runs inside the simulation process)

To restart the containers:
1. From the terminal connected to your Brev instance, run `docker compose down`
2. Now run `./setup.sh kit` or `./setup.sh kitless` with the same selection used at deployment.
3. Confirm containers mentioned above are all running using `docker ps`


## Licensing Terms

By clicking the "Deploy Launchable" button, you agree to the NVIDIA Isaac Sim Additional Software and Materials License Agreement found here https://www.nvidia.com/en-us/agreements/enterprise-software/isaac-sim-additional-software-and-materials-license/.
