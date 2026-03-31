#Delete data collection

# Address.delete_all
# ContactNumber.delete_all
# Company.destroy_all
# Family.delete_all
# Principal.destroy_all
# Business.delete_all
# Employee.delete_all
# Note.delete_all
# Address.delete_all
# AddressMapping.delete_all
# ContactNumber.delete_all
# Principal.delete_all
# Business.delete_all
# ContactChangeRequest.delete_all
# ChangeRequestMapping.delete_all
# QuestionaireAnswer.delete_all
# Role.delete_all
# Right.delete_all
# RolesRight.delete_all
# Document.delete_all
# FeduciaryDocument.delete_all
# Task.delete_all
# TaskGroup.delete_all
# User.delete_all

#Creating Data collection

# QuestionType.create(name: "5500")
# QuestionType.create(name: "Plans")
# AddressType.create(address_type: "Biling Address")
# AddressType.create(address_type: "Mailing Address")
# AddressType.create(address_type: "Business Address")
# AddressType.create(address_type: "Home Address")
# AddressType.create(address_type: "Legal Address")
# AddressType.create(address_type: "Old Address")
# AddressType.create(address_type: "Overnight Address")
# AddressType.create(address_type: "Physical Address")

# Role.create(name: "Admin")
# RolesRight.create(role_id: Role.last.id,role_type: {"rights":""})
# User.create(user_type: 1,category_type: 1,username: "haris",email: "hariszahid944@gmail.com",password: "123456",role_id: Role.last.id)
# TaskGroup.create(user_id: User.last.id)
# Role.create(name: "Technician")
# RolesRight.create(role_id: Role.last.id,role_type: {"rights":""})
# User.create(user_type: 1,category_type: 1,username: "Chris",email: "chris@gmail.com",password: "123456",role_id: Role.last.id)
# TaskGroup.create(user_id: User.last.id)
# Role.create(name: "Main Contact")
# RolesRight.create(role_id: Role.last.id,role_type: {"rights":""})
# User.create(user_type: 1,category_type: 1,username: "Anderson",email: "anderson@gmail.com",password: "123456",role_id: Role.last.id)
# TaskGroup.create(user_id: User.last.id)

# Client.delete_all
# Plan.delete_all
# ProjectTemplate.delete_all
# BeiContact.delete_all
# BeiEmployee.delete_all
# Project.delete_all
# ProjectTaskGroup.delete_all
# ProjectTask.delete_all
# Category.delete_all
# SubCategory.delete_all

# Category.create(category_type: "Plan type")
# SubCategory.create(category_id: Category.last.id,name: "401(k)")
# SubCategory.create(category_id: Category.last.id,name: "403(b)")
# SubCategory.create(category_id: Category.last.id,name: "457")
# SubCategory.create(category_id: Category.last.id,name: "Cash Balance")
# SubCategory.create(category_id: Category.last.id,name: "Defined Benefit")
# SubCategory.create(category_id: Category.last.id,name: "ESOP")
# SubCategory.create(category_id: Category.last.id,name: "Money Purchase")
# SubCategory.create(category_id: Category.last.id,name: "N/A")
# SubCategory.create(category_id: Category.last.id,name: "Profit Sharing")
# SubCategory.create(category_id: Category.last.id,name: "Safe Harbor 401(K) 3%")
# SubCategory.create(category_id: Category.last.id,name: "Safe Harbor 401(K) 3% - Maybe")
# SubCategory.create(category_id: Category.last.id,name: "Simple 401K")
# SubCategory.create(category_id: Category.last.id,name: "Stock Bonus")

# Category.create(category_type: "Plan Status")
# SubCategory.create(category_id: Category.last.id,name: "Active")
# SubCategory.create(category_id: Category.last.id,name: "Inactive")

# Category.create(category_type: "Profession")
# SubCategory.create(category_id: Category.last.id,name: "Attorney")
# SubCategory.create(category_id: Category.last.id,name: "Clerk")
# SubCategory.create(category_id: Category.last.id,name: "Accountants")

# Category.create(category_type: "Project Type")
# SubCategory.create(category_id: Category.last.id,name: "1099 R")
# SubCategory.create(category_id: Category.last.id,name: "Annual Administration")
# SubCategory.create(category_id: Category.last.id,name: "Annual Administration - No Census")
# SubCategory.create(category_id: Category.last.id,name: "Document Collection")
# SubCategory.create(category_id: Category.last.id,name: "Extension")
# SubCategory.create(category_id: Category.last.id,name: "General Web Collection")
# SubCategory.create(category_id: Category.last.id,name: "Loan")
# SubCategory.create(category_id: Category.last.id,name: "Monthly Projects")
# SubCategory.create(category_id: Category.last.id,name: "New Plan Conversion/Setup")
# SubCategory.create(category_id: Category.last.id,name: "Notices")
# SubCategory.create(category_id: Category.last.id,name: "One Off")
# SubCategory.create(category_id: Category.last.id,name: "Plan Amendment")
# SubCategory.create(category_id: Category.last.id,name: "Plan Audit")
# SubCategory.create(category_id: Category.last.id,name: "Plan Conversion")
# SubCategory.create(category_id: Category.last.id,name: "Quarterly Valuation")
# SubCategory.create(category_id: Category.last.id,name: "Restatement")
# SubCategory.create(category_id: Category.last.id,name: "test")
# SubCategory.create(category_id: Category.last.id,name: "Trust Accounting")
# SubCategory.create(category_id: Category.last.id,name: "Workflow Setup")
# SubCategory.create(category_id: Category.last.id,name: "Live Project")
# SubCategory.create(category_id: Category.last.id,name: "Template")

# id = Category.where(category_type: "Project Type").last.id
# project_type = SubCategory.find_by(name: "Annual Administration",category_id: id)
# ProjectTemplate.create(name: 'Master Template', project_type: project_type.id)
# Category.create(category_type: "Security role")
# SubCategory.create(category_id: Category.last.id,name: "System Administrator")

# Category.create(category_type: "Category")

# Category.create(category_type: "Status")
# SubCategory.create(category_id: Category.last.id,name: "Abandoned-On Hold")
# SubCategory.create(category_id: Category.last.id,name: "Active")
# SubCategory.create(category_id: Category.last.id,name: "AR Hold")
# SubCategory.create(category_id: Category.last.id,name: "In flux")
# SubCategory.create(category_id: Category.last.id,name: "Plan Termination-Pending")
# SubCategory.create(category_id: Category.last.id,name: "Setup Incomplete")
# SubCategory.create(category_id: Category.last.id,name: "Term of Services-Pending")
# SubCategory.create(category_id: Category.last.id,name: "Terminated Plan")
# SubCategory.create(category_id: Category.last.id,name: "Terminated Services")
# SubCategory.create(category_id: Category.last.id,name: "Loan")
# SubCategory.create(category_id: Category.last.id,name: "Monthly Projects")

# Category.create(category_type: "Admin type")
# SubCategory.create(category_id: Category.last.id,name: "5500 Only")
# SubCategory.create(category_id: Category.last.id,name: "Compliance Only")
# SubCategory.create(category_id: Category.last.id,name: "Consulting Only")
# SubCategory.create(category_id: Category.last.id,name: "Document Only")
# SubCategory.create(category_id: Category.last.id,name: "Full Administration")
# SubCategory.create(category_id: Category.last.id,name: "No Entry")

# Category.create(category_type: "Mailing type")
# SubCategory.create(category_id: Category.last.id,name: "All Contacts")
# SubCategory.create(category_id: Category.last.id,name: "Plan Contacts")
# SubCategory.create(category_id: Category.last.id,name: "Plan Contact-No duplicates")
# SubCategory.create(category_id: Category.last.id,name: "Census Reminders")
# SubCategory.create(category_id: Category.last.id,name: "Census Requests")
# SubCategory.create(category_id: Category.last.id,name: "General Web Collection Reminder")
# SubCategory.create(category_id: Category.last.id,name: "General Web Collection Request")

# Category.create(category_type: "From type")
# SubCategory.create(category_id: Category.last.id,name: "Employee Plan Role")
# SubCategory.create(category_id: Category.last.id,name: "Static Email Address")

# Category.create(category_type: "Assigned To")
# SubCategory.create(category_id: Category.last.id,name: "Accounting")
# SubCategory.create(category_id: Category.last.id,name: "Actuary")
# SubCategory.create(category_id: Category.last.id,name: "Administrator")
# SubCategory.create(category_id: Category.last.id,name: "Billing")
# SubCategory.create(category_id: Category.last.id,name: "Consultant")
# SubCategory.create(category_id: Category.last.id,name: "Data Conversion")
# SubCategory.create(category_id: Category.last.id,name: "Document Spcialist")
# SubCategory.create(category_id: Category.last.id,name: "MGA Processor")
# SubCategory.create(category_id: Category.last.id,name: "Power User")
# SubCategory.create(category_id: Category.last.id,name: "Principal")
# SubCategory.create(category_id: Category.last.id,name: "Remote Processor")
# SubCategory.create(category_id: Category.last.id,name: "Team Leader")

# Category.create(category_type: "Blast Email Category")
# SubCategory.create(category_id: Category.last.id,name: "N/A")

# Category.create(category_type: "Time Code")
# SubCategory.create(category_id: Category.last.id,name: "100 New Client Set Up-General")
# SubCategory.create(category_id: Category.last.id,name: "200 Annual Administration-General")
# SubCategory.create(category_id: Category.last.id,name: "300 Term Of Services-General")
# SubCategory.create(category_id: Category.last.id,name: "400 Plan Termination-General")
# SubCategory.create(category_id: Category.last.id,name: "500 Client Services")
# SubCategory.create(category_id: Category.last.id,name: "999 Workflow Maintenance")

# Category.create(category_type: "Workqueue")
# SubCategory.create(category_id: Category.last.id,name: "Accounting")
# SubCategory.create(category_id: Category.last.id,name: "Loan And Distributions")
# SubCategory.create(category_id: Category.last.id,name: "Consultant")
# SubCategory.create(category_id: Category.last.id,name: "Management Executive Team")
# SubCategory.create(category_id: Category.last.id,name: "Operations")
# SubCategory.create(category_id: Category.last.id,name: "Sales And Marketing")

# Category.create(category_type: "Confirmation Types")
# SubCategory.create(category_id: Category.last.id,name: "Date")
# SubCategory.create(category_id: Category.last.id,name: "Date + Checkbox")
# SubCategory.create(category_id: Category.last.id,name: "Date - N/A")
# SubCategory.create(category_id: Category.last.id,name: "Percent")
# SubCategory.create(category_id: Category.last.id,name: "Pass/Fail")
# SubCategory.create(category_id: Category.last.id,name: "Date + Peer Review")
# SubCategory.create(category_id: Category.last.id,name: "Yes/No")

# Category.create(category_type: "Contact-Prefix")
# SubCategory.create(category_id: Category.last.id,name: "Dr")
# SubCategory.create(category_id: Category.last.id,name: "Miss")
# SubCategory.create(category_id: Category.last.id,name: "Mr")
# SubCategory.create(category_id: Category.last.id,name: "Mrs")
# SubCategory.create(category_id: Category.last.id,name: "Ms")
# SubCategory.create(category_id: Category.last.id,name: "Prof")
# SubCategory.create(category_id: Category.last.id,name: "Rev")

# Category.create(category_type: "Contact-Suffix")
# SubCategory.create(category_id: Category.last.id,name: "CPA")
# SubCategory.create(category_id: Category.last.id,name: "D.D.S")
# SubCategory.create(category_id: Category.last.id,name: "D.D.S P.S")
# SubCategory.create(category_id: Category.last.id,name: "D.M.D")
# SubCategory.create(category_id: Category.last.id,name: "D.O")
# SubCategory.create(category_id: Category.last.id,name: "Esq")
# SubCategory.create(category_id: Category.last.id,name: "II")
# SubCategory.create(category_id: Category.last.id,name: "III")
# SubCategory.create(category_id: Category.last.id,name: "IV")
# SubCategory.create(category_id: Category.last.id,name: "Jr.")
# SubCategory.create(category_id: Category.last.id,name: "M.D")
# SubCategory.create(category_id: Category.last.id,name: "O.D")
# SubCategory.create(category_id: Category.last.id,name: "Ph.D")
# SubCategory.create(category_id: Category.last.id,name: "Sr")

# ProjectTaskGroup.create(project_template_id: ProjectTemplate.last.id,name: "Group",sequence: 1,active: true ,is_master_task_group: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Plan ID",sequence: 1,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Legal Plan Name",sequence: 2,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Plan End",sequence: 3,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Period End",sequence: 4,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Plan Type",sequence: 5,active: true)

# ProjectTaskGroup.create(project_template_id: ProjectTemplate.last.id,name: "Plan Review",sequence: 2,active: true ,is_master_task_group: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Review Plan Document",sequence: 6,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Review Prior Year Administration",sequence: 7,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Review Plan Provisions",sequence: 8,active: true)

# ProjectTaskGroup.create(project_template_id: ProjectTemplate.last.id,name: "Data Preparation",sequence: 3,active: true ,is_master_task_group: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "ASC Census Import *",sequence: 9,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Data Checks",sequence: 10,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Financial Data Import",sequence: 11,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Trust Accounting",sequence: 12,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Print Deposit Summary and INV/Sum ASC Report",sequence: 13,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Run Complete Calculation",sequence: 14,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Sort Census",sequence: 15,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "RMD",sequence: 16,active: true)


# ProjectTaskGroup.create(project_template_id: ProjectTemplate.last.id,name: "Contributions",sequence: 4,active: true ,is_master_task_group: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Contribution Calculation*",sequence: 17,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Contribution Provided to Client",sequence: 18,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Contribution Confirmation*",sequence: 19,active: true)

# ProjectTaskGroup.create(project_template_id: ProjectTemplate.last.id,name: "Compliance Testing",sequence: 5,active: true ,is_master_task_group: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "HCE/KEY Determination",sequence: 20,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Top-Heavy",sequence: 21,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "402(g)",sequence: 22,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Coverage 410(b)",sequence: 23,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "410",sequence: 24,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "401(a)(4)",sequence: 25,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "ADP/ACP",sequence: 26,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "415",sequence: 27,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "404-Deduction Limit",sequence: 28,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Compliance-Testing Review*",sequence: 29,active: true)

# ProjectTaskGroup.create(project_template_id: ProjectTemplate.last.id,name: "Form 5500",sequence: 6,active: true ,is_master_task_group: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Form 5500 Completion",sequence: 30,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Annual Package Review",sequence: 31,active: true)

# ProjectTaskGroup.create(project_template_id: ProjectTemplate.last.id,name: "Prepare Annual Report",sequence: 7,active: true ,is_master_task_group: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Prepare Cover Letter",sequence: 32,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Table of Contents",sequence: 33,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Trust Balance and Income Sheet",sequence: 34,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "5500 & Schedules",sequence: 35,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Filing Authorization",sequence: 36,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Summary Annual Report",sequence: 37,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Participant Statements",sequence: 38,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Valuation Report",sequence: 39,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Compliance Testing",sequence: 40,active: true)

# ProjectTaskGroup.create(project_template_id: ProjectTemplate.last.id,name: "Client Communication",sequence: 8,active: true ,is_master_task_group: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Deliver Annual Report",sequence: 41,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Send 5500 invite",sequence: 42,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Drive 55A",sequence: 43,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "5500",sequence: 44,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Schedule Client Meeting",sequence: 45,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Save Meeting Notes in File",sequence: 46,active: true)

# ProjectTaskGroup.create(project_template_id: ProjectTemplate.last.id,name: "Project Review",sequence: 9,active: true ,is_master_task_group: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "RMD Confirmation of Withdrawal",sequence: 47,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Create and upload vesting*",sequence: 48,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Check vesting*",sequence: 49,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Plan Clean Up Force-Outs",sequence: 50,active: true)

# id = Category.where(category_type: "Project Type").last.id
# project_type = SubCategory.find_by(name: "Annual Administration",category_id: id)

# ProjectTemplate.create(name: 'Client Data Collection', project_type: project_type.id)
# ProjectTaskGroup.create(project_template_id: ProjectTemplate.last.id,name: "Data Collection",sequence: 10,active: true ,is_master_task_group: false)

# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Address",sequence: 51,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Contact Number",sequence: 52,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Company",sequence: 53,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Principal",sequence: 54,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Family",sequence: 55,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Business",sequence: 56,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Contact",sequence: 57,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Plan",sequence: 58,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Form 5500",sequence: 59,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Employee",sequence: 60,active: true)
# ProjectTask.create(project_template_id: ProjectTemplate.last.id,project_task_group_id: ProjectTaskGroup.last.id,name: "Approval",sequence: 61,active: true)

# ProjectTemplate.where(name: "Client Data Collection").update(active: false)