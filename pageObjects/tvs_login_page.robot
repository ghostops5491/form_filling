*** Variables ***
${loc_dealer_code_input}    css=[name='dealerId']
${loc_role_selection_dropdown}    css=[name='roleId']
${loc_branch_dropdown}    css=[name='branchName']
${loc_username_input}    css=[name='loginId']
${loc_password_input}    css=[name='password']
${loc_otp_input}    css=[name='OTP']
${loc_login_button}    css=[type='submit']
${Ok_button}    css=button.createJCBtn

${hamburger_menu}    img[src="assets/icons/menu.png"] >> nth=1
${sales_slide}    a img[src="assets/icons/menu_sales.png"]
${customer_enquiry}    Enquiry
${This_week}    This Week
${custom}    Custom
${enquiry_no}    Enquiry No
${mobile_no}    Mobile No
${search_button}    css=[title="Search"]
${search_bar}    css=[name="searchText"]
${more_options}    css=div.more-icon[title="Click for more options"] img[src="assets/icons/more.png"] >> nth=0
${loader_spinner}    css=div.loader
${modify}    Modify
${view}    View

${customer_booking}    Booking
${create_new_booking}    Create New
${booking_search_enquiry}    css=[name="ENQUIRY_NO"]
${create_new_cancel}    Cancel