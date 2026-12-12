# Set up Retail Store Sales

**THIS IS AN EXAM. YOUR SUBMISSION REPOSITORY MUST BE IN THE HAU-6ADET ORGANIZATION AND MUST BE PRIVATE.**

New to Git, or not sure what clone, commit and push mean? Read **[Git basics](https://github.com/HAU-6ADET/m1a0-classcode-yourname/blob/main/GIT-BASICS.md)** first. It explains every Git step in this guide and what to do when one goes wrong.

You need Git, Visual Studio Code and an internet connection. Install Dart 3.11.5 or newer within Dart 3.

## Create your private activity repo

Accept the invitation to [HAU-6ADET](https://github.com/HAU-6ADET). If the instructor already gave you an activity repo, use it. Otherwise, choose **Use this template → Create a new repository** on the starter, set the owner to **HAU-6ADET**, and choose **Private**.

Name your repo `m5a5-CLASSCODE-USERNAME`. Replace CLASSCODE with the numeric class code shown in your Canvas course and USERNAME with your GitHub username. The required prefix is `m5a5-CLASSCODE-` with your actual class code. Use your activity repo for the code and your separate student workspace for notes.

## Open the starter while it is private

Sign in to GitHub and open your activity copy. In VS Code, use **Git: Clone** and select the repository or paste its HTTPS URL. Sign in through the browser when asked. Open the cloned folder and run the program.

~~~sh
dart pub get
dart run lib/main.dart
~~~

Confirm that you can open, run, and push to your private activity copy before the exam clock starts.

## Start the activity on a lab computer

First, create your **private** activity copy in **HAU-6ADET** as described above. Then run the command for your lab computer.

**Mac.** Open Terminal and run:

```bash
cd ~ && curl -fsSLO https://raw.githubusercontent.com/HAU-6ADET/m5a5-retail-sales-template/main/start-activity-mac.sh && bash start-activity-mac.sh
```

**Windows.** Open Windows PowerShell from the Start menu and run:

```powershell
irm https://raw.githubusercontent.com/HAU-6ADET/m5a5-retail-sales-template/main/start-activity-windows.ps1 | iex
```

Follow the browser sign-in prompts. From your activity copy on GitHub, open **Code**, select **HTTPS**, and copy the URL. In the terminal that the launcher leaves open, run `git clone` with that URL, then open the cloned folder in VS Code. Run `dart run lib/main.dart` to check that the starter opens.

## Submit your work

In VS Code, commit and push your work. In your private HAU-6ADET repository on GitHub, open the finished commit. Copy the full URL containing `/commit/` and submit it in Canvas using **Website URL**.
