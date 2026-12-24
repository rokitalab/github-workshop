---
title: Workshop Demos
nav_title: Demos
---

These demos walk through copying a GitHub repository, running an analysis in Docker, and sharing your changes. 
Please complete the [Pre-workshop Setup](setup_overview.md) first.

## Demo 1: Navigate and clone a GitHub repository

___

### Connect your computer to GitHub

We will read and write to GitHub repositories using SSH (Secure Shell Protocol), which requires an SSH key on your computer.
If you have already added an SSH key to GitHub, skip to the next section.

1. Create the key. Run this command in your terminal from any directory, and press `enter` at each prompt to accept the defaults:

   ```
   ssh-keygen -t ed25519
   ```

   If you are told that the key already exists, answer `n` and use your existing key.

2. Print your public key and copy the output:

   ```
   cat ~/.ssh/id_ed25519.pub
   ```

3. In GitHub, go to **Settings** → **SSH and GPG keys** and click **New SSH key**. Paste the key in the **Key** box, add an informative title, and click **Add SSH key**.

### Fork and clone the repository

1. Go to the [pbta-genetic-ancestry repository](https://github.com/rokitalab/pbta-genetic-ancestry) and click **Fork** to create your own copy on GitHub. You will push changes to this copy in Demo 3.

2. Navigate to the directory where you want to store the repository:

   ```
   cd path/to/directory
   ```

3. Clone your fork:

   ```
   git clone git@github.com:<github_username>/pbta-genetic-ancestry.git
   ```

4. Enter the repository:

   ```
   cd pbta-genetic-ancestry
   ```

5. View the contents of the repository:

   ```
   ls -a
   ```

6. Display the state of the working directory:

   ```
   git status
   ```

## Demo 2: Run an analysis module in a Docker container

___

### Pull and run the Docker image

Make sure Docker Desktop is open, then run these commands from the repository root directory.

1. Pull the Docker image:

   ```
   docker pull --platform linux/amd64 pgc-images.sbgenomics.com/rokita-lab/pbta-ancestry:v1.0.0
   ```

2. Run the Docker container:

   ```
   docker run --platform linux/amd64 --name pbta-ancestry -d -e PASSWORD=pass -p 8787:8787 -v "$PWD":/home/rstudio/pbta-genetic-ancestry pgc-images.sbgenomics.com/rokita-lab/pbta-ancestry:v1.0.0
   ```

   `--platform linux/amd64` lets the image run on Macs with Apple silicon (M1 or later).

3. Open a shell inside the container:

   ```
   docker exec -ti pbta-ancestry bash
   ```

### Download the repository data

1. Inside the container, navigate to the repository root directory:

   ```
   cd /home/rstudio/pbta-genetic-ancestry
   ```

2. Run the download script:

   ```
   bash download_data.sh
   ```

### Run the module

Now we have everything we need to run the analysis modules in the repository.
As an example, let's run the `add-histologies` module.

1. Navigate to the module directory:

   ```
   cd analyses/add-histologies
   ```

2. Run the module:

   ```
   bash run_module.sh
   ```

3. Exit the container:

   ```
   exit
   ```

4. We don't want to keep any changes made by running this module. From the repository root directory on your computer, set them aside:

   ```
   git stash
   ```

## Demo 3: Create a feature branch and push changes

___

### Create a branch and add a module

1. From the repository root directory on your computer, create a new branch. Our branch names use the format `<github_username>/<issue#>-<short_description>`:

   ```
   git checkout -b <github_username>/1-gender-dist
   ```

2. Download the workshop materials next to your repository, then copy the `gender-dist` module into `analyses/`:

   ```
   git clone https://github.com/rokitalab/github-workshop.git ../github-workshop
   cp -r ../github-workshop/materials/gender-dist analyses/
   ```

3. Open a shell inside the container again:

   ```
   docker exec -ti pbta-ancestry bash
   ```

4. Navigate to the `gender-dist` module and run it:

   ```
   cd /home/rstudio/pbta-genetic-ancestry/analyses/gender-dist
   bash run_module.sh
   ```

5. After the module completes successfully, exit the container:

   ```
   exit
   ```

### Stage, commit, and push your changes

1. Check the state of the working directory:

   ```
   git status
   ```

   You should see `analyses/gender-dist/` listed under `Untracked files`.

2. Stage the files in the module:

   ```
   git add analyses/gender-dist/README.md
   git add analyses/gender-dist/run_module.sh
   git add analyses/gender-dist/gender-distribution.R
   git add analyses/gender-dist/plots/plot_group_gender_ct_enr_heatmap.pdf
   ```

   If you run `git status` again, you should see these files under `Changes to be committed`.

3. Commit the files with a short message:

   ```
   git commit -m "add gender-dist analysis module"
   ```

4. Push the branch to your fork:

   ```
   git push -u origin <github_username>/1-gender-dist
   ```

### Open a pull request

GitHub prints a link for opening a pull request after you push.
To practice without sending changes to the original repository, set the **base repository** to your own fork.

### Clean up

When you are finished, stop and remove the container:

```
docker rm -f pbta-ancestry
```
