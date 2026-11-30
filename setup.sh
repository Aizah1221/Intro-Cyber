#!/bin/bash

# This script MUST be run with sudo
# This script creates multiple users based on an array of usernames.
#
# Username array
usernames=("user1" "user2" "user3")

# create the users by looping through the array
for username in "${usernames[@]}"
do

# Deletes the directories and the users, then adds them back in case they previously existed
    sudo rm -rf /home/user1
    sudo rm -rf /home/user2
    sudo rm -rf /home/user3
    sudo userdel user1
    sudo userdel user2
    sudo userdel user3
    sudo useradd -m user1
    sudo useradd -m user2
    sudo useradd -m user3

done

echo "Successfully created users"

# Makes directories "homework" and "projects" in the home directory for each user
sudo mkdir /home/user1/homework
sudo mkdir /home/user1/projects
sudo mkdir /home/user2/homework
sudo mkdir /home/user2/projects
sudo mkdir /home/user3/homework
sudo mkdir /home/user3/projects

echo "Successfully created user directories"

# Creating file homework1 in user1's homework directory
# Putting the line 'My Answers' into the newly created homework1 file

sudo touch /home/user1/homework/homework1
echo "My Answers" >/home/user1/homework/homework1

echo "Successfully created file homework1 and a line 'My Answers'"

# Creates a hard link from “homework1” in User 2’s “homework” directory to “homework1” in User 1’s “homework” directory.

sudo ln /home/user1/homework/homework1 /home/user2/homework/homework1

echo "Hard link created from homework1 in User 2 homework directory to homework1 in User 1 homework directory."

# Creates a symbolic link from “homework1” in User 3’s “homework” directory to “homework1” in User 1’s “homework” directory.

sudo ln -s /home/user1/homework/homework1 /home/user3/homework/homework1

echo "Symbolic link created from user1 to user3"

# Prints what is in the file for each user

sudo cat /home/user1/homework/homework1
sudo cat /home/user2/homework/homework1
sudo cat /home/user3/homework/homework1

echo "Printed content of the file in each user's directory"