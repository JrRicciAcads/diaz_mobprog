# diaz_mobprog

A new Flutter project.

## Lab Activity 2: Discussion

I used lists of maps to store the sample posts and notifications, then displayed them with `ListView.builder`. Each post has its own name, content, date, like count, and an image flag, so the card can show the sample asset or leave the image area empty. The feed contains 10 sample posts and the notification list generates 20 sample notifications.

The enhancements add a third Profile tab, an AppBar title that follows the selected tab, and the FaceBOOK app name with a Facebook-inspired blue palette. A challenge was making posts with and without images display correctly; I used the image flag to decide whether to show the bundled asset. Keeping each post's date and like count in its map also makes the displayed values easy to update.
