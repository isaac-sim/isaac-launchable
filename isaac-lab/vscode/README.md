# Isaac Launchable Usage

This project provides a simple way to interact with Isaac Lab and Isaac Sim, either on the cloud or locally.
See the [project repo](https://github.com/isaac-sim/isaac-launchable) for more detailed instructions, but below is a quickstart guide.

## Web Viewer

Both container variants use `/viewer/`. Kit shows the streamed Isaac Sim UI; kitless shows Isaac Lab's built-in Viser viewer after you start a simulation. Refresh the viewer after restarting the simulation.

Kitless does not include Isaac Sim or Kit streaming. Choose the Kit deployment when you need standalone Isaac Sim.

Viser is also available at `/viser/` in both containers. In the full container, use `--viz viser` for Viser alone or `--viz kit,viser --livestream 2` for both viewers on supported tasks. Open `/viewer/` for Kit and `/viser/` for Viser. The `physics=`, `renderer=`, and `--viz` selections are independent, subject to the task's supported backends and the dependencies installed in your container.

### To view in a separate tab
1. Run a command that starts Isaac Sim, or Isaac Lab (see below)
2. Copy your current URL (ie `https://isaac.brevlab-1234`)
3. Open a new tab in your browser and paste the URL, changing the end to `/viewer/` (ie `https://isaac.brevlab-1234/viewer`)
4. The viewer will appear when the app is ready. In kitless mode, wait for Viser to start before opening the page.

### To view inside VSCode
1. Run a command that starts Isaac Sim, or Isaac Lab (see below)
2. Press `Ctrl+Shift+P` (or `Cmd+Shift+P` on Mac)
3. Type "Simple Browser: Show"
4. Enter URL: `/viewer/`
5. The viewer will appear when the app is ready.

## Running Isaac Lab 3.0.0

### Kitless container

Run the upstream Cartpole example with Newton physics and Viser:

```console
cd /workspace/isaaclab
uv run isaaclab train --rl_library rsl_rl --task Isaac-Cartpole physics=newton_mjwarp --viz viser --num_envs 64
```

Open `/viewer/` on the same address as VSCode once Viser is ready. Use this URL instead of the internal `localhost:8080` URL printed by Viser. No separate viewer app or streaming ports are required.

Use `--viz none` for training without a viewer. `--livestream`, `--viz kit`, and `/isaac-sim/runheadless.sh` require the Kit container. Viser provides scene visualization, not the Isaac Sim desktop.

### Kit container

Both GA images include `uv` and a preinstalled Python environment. Use `uv run isaaclab` in either container.

Run the upstream Cartpole example with the streaming Isaac Sim experience:

```console
cd /workspace/isaaclab
uv run isaaclab zero_agent --task Isaac-Cartpole physics=newton_mjwarp --num_envs 4 --livestream 2 --viz kit
```

To run any other Isaac Lab commands, simply append the same argument as shown above: `--livestream 2 --viz kit`.

Then follow the Web Viewer instructions above.

Note you **must** pass `--viz kit`.

## Running Isaac Sim 6.2.0

Requires the Kit container.

You can run the streaming Isaac Sim application at any time with the following command.

```console
# Option 1: requires EULA acceptance
/isaac-sim/runheadless.sh

# Option 2: to automatically accept the EULA:
ACCEPT_EULA=y /isaac-sim/runheadless.sh
```

Then follow the Web Viewer instructions above.
