# Use ROS 2 Humble from Docker Hub as the base image
FROM osrf/ros:jazzy-desktop-full
# Set non-interactive frontend fodebconf
ENV DEBIAN_FRONTEND=noninteractive

ENV ROS_DISTRO=jazzy

# Set arguments for user creation
ARG USERNAME=mobile
ARG USER_UID=1000
ARG USER_GID=$USER_UID

RUN touch /var/mail/ubuntu && chown ubuntu:ubuntu /var/mail/ubuntu && \
    userdel -r ubuntu


RUN groupadd --gid $USER_GID $USERNAME \
    && useradd --uid $USER_UID --gid $USER_GID -m $USERNAME \
    && apt-get update \
    && apt-get install -y sudo \
    && echo $USERNAME ALL=\(root\) NOPASSWD:ALL > /etc/sudoers.d/$USERNAME \
    && chmod 0440 /etc/sudoers.d/$USERNAME


# Update and install necessary packages
RUN apt-get update && apt-get upgrade -y \
    && apt-get install -y sudo curl gnupg2 lsb-release net-tools python3-pip \
    && curl -sSL https://raw.githubusercontent.com/ros/rosdistro/master/ros.asc | apt-key add - \
    && echo "deb http://packages.ros.org/ros2/ubuntu $(lsb_release -cs) main" > /etc/apt/sources.list.d/ros2-latest.list

# Install slcan-utils from source if not available
RUN apt-get install -y git build-essential \
    && git clone https://github.com/linux-can/can-utils.git \
    && cd can-utils \
    && make \
    && make install

# Обновление и установка базовых пакетов
RUN apt-get update && apt-get upgrade -y && \
    apt-get install -y \
    sudo \
    git \
    python3-pip \
    ros-${ROS_DISTRO}-ros-gz \
    ros-${ROS_DISTRO}-robot-state-publisher \
    ros-${ROS_DISTRO}-joint-state-publisher \
    ros-${ROS_DISTRO}-xacro \
    ros-${ROS_DISTRO}-rviz2 \
    ros-${ROS_DISTRO}-slam-toolbox \
    ros-${ROS_DISTRO}-navigation2 \
    ros-${ROS_DISTRO}-ros2-control \
    ros-${ROS_DISTRO}-ros2-controllers \
    ros-${ROS_DISTRO}-controller-manager \
    ros-${ROS_DISTRO}-hardware-interface \
    ros-${ROS_DISTRO}-transmission-interface \
    ros-${ROS_DISTRO}-urdf \
    ros-${ROS_DISTRO}-urdfdom \
    ros-${ROS_DISTRO}-urdfdom-headers \
    ros-${ROS_DISTRO}-urdf-tutorial \
    ros-${ROS_DISTRO}-nav2-bringup \
    ros-${ROS_DISTRO}-apriltag-ros \
    ros-${ROS_DISTRO}-gz-ros2-control \
    x11-apps \
    xauth \
    --fix-missing

# Clean up
RUN apt-get clean && rm -rf /var/lib/apt/lists/*

# Install colcon and necessary extensions using pip
# RUN pip3 install -U colcon-common-extensions


# Set up workspace  
# WORKDIR /home/ws/src
# COPY . /home/ws/src

# Copy startup script and set permissions
# COPY startup.bash /home/ws/startup.bash
# RUN chmod +x /home/ws/startup.bash



# RUN mkdir -p src && \
#     . /opt/ros/${ROS_DISTRO}/setup.sh && \
#     colcon build

# Set up workspace permissions
# RUN chown -R ${USER_UID}:${USER_GID} /home/ws

# USER ${USERNAME}
# WORKDIR /home/ws

# Initialize rosdep (run as user)
RUN sudo rosdep init || true \
    && rosdep update

# Добавляем source в .bashrc
RUN echo "source /opt/ros/${ROS_DISTRO}/setup.bash" >> /home/$USERNAME/.bashrc

CMD ["bash"]


# # Установка can-utils (для работы с CAN-шиной)
# RUN git clone https://github.com/linux-can/can-utils.git && \
#     cd can-utils && \
#     make && \
#     make install && \
#     cd .. && \
#     rm -rf can-utils


# # Установка зависимостей Python
# RUN pip3 install pyserial transforms3d


