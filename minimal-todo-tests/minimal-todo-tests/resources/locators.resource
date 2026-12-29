*** Variables ***
# Confirmed in search excerpts of the app source (or a fork of it)
${FAB_ADD}           id=addToDoItemFAB
${LIST}              id=toDoRecyclerView
${EMPTY_VIEW}        id=toDoEmptyView
${TITLE_INPUT}       id=userToDoEditText
${REMINDER_SWITCH}   id=toDoHasDateSwitchCompat
${FAB_SAVE}          id=makeToDoFloatingActionButton
${UNDO}              xpath=//*[@text='UNDO' or @text='Undo']

# NOT CONFIRMED: check these with Appium Inspector before the first run
${DATE_FIELD}        id=newTodoDateEditText
${TIME_FIELD}        id=newTodoTimeEditText
${CLOSE_BUTTON}      xpath=//*[@content-desc="นำทางขึ้น"]
${OVERFLOW}          xpath=//*[@content-desc="ตัวเลือกเพิ่มเติม"]
${MENU_SETTINGS}     xpath=//*[@text='Settings']
${MENU_ABOUT}        xpath=//*[@text='About']
${NIGHT_MODE}        xpath=//*[@text='Night mode' or @text='Night Mode']
${CHECKBOX}          xpath=//android.widget.CheckBox
