# Minimal-Todo test cases

Precondition for all cases unless stated: app installed, data cleared, main screen open.
Priority: P1 = core, P2 = important, P3 = minor.

| ID | Feature | Steps | Expected result | Priority | Automated |
|----|---------|-------|-----------------|----------|-----------|
| TC01 | Empty state | Launch the app | Empty-list view is shown | P2 | Yes |
| TC02 | Add | Tap +, type "Buy milk", save | Item is listed | P1 | Yes |
| TC03 | Validation | Tap +, save with no title | Stays on the edit screen | P2 | Yes |
| TC04 | Cancel | Tap +, type a title, tap close | Nothing is added | P2 | Yes |
| TC05 | Boundary | Add a long title with symbols and Thai text | Saved unchanged | P3 | Yes |
| TC06 | Persistence | Add item, press Home, kill and reopen app | Item is still listed | P1 | Yes |
| TC07 | Edit | Tap an item, change title, save | New title replaces old, no duplicate | P1 | Yes |
| TC08 | Delete | Swipe an item | Item removed, empty view shown | P1 | Yes |
| TC09 | Undo | Delete an item, tap UNDO | Item restored | P1 | Yes |
| TC10 | Reorder | With two items, long-press and drag one onto the other | Order changes | P3 | Yes |
| TC11 | Reminder | Tap +, turn reminder on | Date and time fields appear | P1 | Yes |
| TC12 | Reminder | Turn reminder on, then off | Date and time fields are hidden | P2 | Yes |
| TC13 | Settings | Turn on night mode, restart, reopen Settings | Setting stays on | P2 | Yes |
| TC14 | About | Open About, go back | Returns to main screen | P3 | Yes |
| TC15 | Notification | Set a reminder 2 minutes ahead, wait | Notification shows the title | P1 | Manual |
| TC16 | Reminder actions | Tap the notification; snooze, then repeat and remove | Snooze reschedules; remove deletes item | P1 | Manual |
| TC17 | Past time | Set a reminder time in the past, save | User is warned or no reminder is set | P2 | Manual |
| TC18 | Theme | Turn night mode on and view each screen | Dark theme, text readable | P3 | Manual |
| TC19 | Rotation | Type a title, rotate the device | Typed text is kept | P3 | Manual |
| TC20 | Reboot | Set a future reminder, reboot the device | Reminder still fires | P2 | Manual |
