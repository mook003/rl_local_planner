
## Installation & launch

```bash
git clone git@gitlab.pg.innopolis.university:e.shlomov/rl_local_planner.git
```

### Docker

In `rl_local_planner` folder:

#### One-liner, simulator 


```docker
docker compose up --build simulator
```

#### Development, simulator
If you want to play around, you could launch the terminal:
```docker
docker compose up --build terminal
```

You can attach to the docker from other terminals, by running:
```docker
docker compose exec terminal bash
```

Inside there, you have to build the project manually:
```bash
source /opt/ros/jazzy/setup.bash
colcon build
source install/setup.bash
ros2 launch yahboom_rosmaster_bringup rosmaster_x3_navigation_launch.py
```
