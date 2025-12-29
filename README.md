Shorebird – Flutter 

• Shorebird is a code push solution for Flutter apps. It is used for Over The Air Updates (OTA). 
• It allows developers to ship Dart code updates directly to users without going through the Play Store or 
App Store review as long as the update does not change native code. 
In short: 
Fix bugs and improve logic instantly, without waiting for store approvals. 



• Advantages: 
➢ Instant Updates 
➢ No App Store Re-Submission 
➢ No Different Syntax or Widgets to Use Like Stac 

• Disadvantages: 
➢ No Native Code Updates (Kotlin/Java/Swift) [Adding Permission in manifest file included] 
➢ Dependent on Shorebird Platform (if Shorebird server is down then code push not possible) 
➢ Can not add new assets like fonts or images etc. 



Comparison With Stac and Firebase Remote Config: 
![alt text](image.png)
 
INSTALLATION: 
1. Install Shorebird CLI: 
• Windows:   
➢ Set-ExecutionPolicy RemoteSigned -scope CurrentUser 
➢ iwr -UseBasicParsing 'https://raw.githubusercontent.com/shorebirdtech/install/main/install.ps1'|iex 
• Mac/Linux 
➢ curl --proto '=https' --tlsv1.2 https://raw.githubusercontent.com/shorebirdtech/install/main/install.sh -sSf | bash 
2. Login to Shorebird (cmd: shorebird login)  
3. Integrate With Project: 
• shorebird init 
[This will generate shorebird.yaml file into the project which will have app_id which through which it identifies our app] 
4. Create Release: 
• shorebird release android   
[here instead of android we can use ios or web or windows etc.] 
[This will generate the .aab  format file which we have to upload to the playstore one time only] 
5. Preview or Run the App into Device 
• shorebird preview 
6. Patch or Update The App 
• shorebird patch android 

Now As We restart the app it will look for any changes if changes are made then it will download the changes in the 
background and won’t interfere to user 


Control the Update Behavior: 
➢ For controlling the Default Behavior of background auto update we can use package 
“shorebird_code_push”. 
➢ Purpose of the Code Push Package 
o By default, Shorebird: 
▪ Automatically checks for updates 
▪ Downloads patches silently 
▪ Applies them on next app restart 
o The code push package lets you: 
▪ Detect updates manually 
▪ Show custom UI (dialogs, banners) 
▪ Control when updates are applied. 


➢ Working: 
o App Starts 
o Package checks for available patch 
o Then, you decide : Apply immediately, Apply later, Ask user to restart etc. 
o In shorebird.yaml uncomment “auto-update: false” 


LINKS: 
Documentation: https://docs.shorebird.dev/getting-started/ 
Console: https://console.shorebird.dev/ 
Tutorial Video by Shorebird Creator [creator of BLoC too]: https://www.youtube.com/watch?v=EIiBDoVHlNc 
Github Repo Example:  https://github.com/harsh308050/shorebirdexample 
 
NOTE: 
- Shorebird patches are Applied per release version A patch made for v1.0.0 won’t apply to v1.1.0 
- Publish new release when you add the dependencies into the code