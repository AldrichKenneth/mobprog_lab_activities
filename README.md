Lab Activity 3: Discussion

To add the Profile screen, I reused the widgets I already had instead of building new ones for it. The newsfeed card, which I renamed PostCard, now builds the wall posts on the Profile tab. The notification widget, renamed CustomInformation, builds the rows in the About tab. I also added a CustomButton widget for the Follow and Message buttons. Because each widget takes its data through parameters, I only had to pass in different values for each screen. The Profile screen is the fourth page in the PageView in home_screen.dart, with a new person icon in the bottom navigation bar. The AppBar title for that tab is my name, so the title list in home_screen.dart has a fourth entry.

The first challenge was that the template code expected widgets that didn't match mine. It used PostCard and CustomInformation with parameters like imageUrl and profileImageUrl, but my project had NewsFeedCard and Notification with different names and parameters. I renamed the widgets and added the missing parameters. This also fixed two imports that were pointing at file names that no longer existed.

The second challenge was images. The template used network images in some places and asset images in others, and an empty or broken value would crash or show a red error box. I made one small widget, CustomImage, that checks whether a value is empty, a URL or an asset path. If the value is empty or the image fails to load, it shows a fallback instead. Avatars fall back to a person icon, and post images fall back to the "Image Placeholder" box. Every screen uses this widget, so the fallback behaves the same everywhere.

The third challenge was the dark theme. The template used Colors.white, Colors.black and Colors.grey, which were hard to read on my dark background, and the buttons defaulted to black. I replaced them with my FB_* constants and gave the buttons dark-theme defaults. I also moved the profile name, photos, followers and following counts into constants.dart, so I only edit them in one place.

The fourth challenge was the layout of the tabs. The template put a TabBarView inside a box with a fixed height of 2000, which left a lot of empty space. It also put a horizontal swipe area inside my horizontal PageView, so the two could fight over swipes. I switched to a TabController that shows only the selected tab's content, sized to fit. The trade-off is that the profile tabs change by tapping and not by swiping. For the photos tab, I used GridView.count with shrinkWrap and no scrolling of its own, so it sits correctly inside the page's scroll view.

A few smaller problems came up as well. With four items, the bottom navigation bar changes its colors unless I set its type to fixed. Network images also need the INTERNET permission in the main AndroidManifest.xml. They worked in debug mode because that file already had it, but they would have failed in a release build. Finally, the followers and following row looked uneven, because the gap between a number and its label was larger than the gap around the dot, so I made the gaps consistent.




