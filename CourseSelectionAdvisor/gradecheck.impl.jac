impl Exam.checkMarks {
    raise NotImplementedError("Subclasses must implement this method.");
}

impl GetYourMarks.init{
    self.student_data = {};
}


impl GetYourMarks.checkMarks {
    # Step 1: Collect KCSE subject marks
    subjects:list = ["Mathematics", "English", "Kiswahili", "Biology", "Chemistry", "Physics", "History", "Geography", "CRE", "Business", "Agriculture"];
    print("=======================================");
    print("WELCOME TO ACADEMIC CAREER ADVISOR. ENTER YOUR MARKS AND ANSWER RELEVANT QUESTIONS.");
    print("=======================================");
    print("-----------------------------------------------------------------------------------------------------------------");

    marks_dict:dict = {};
    for subj in subjects {
        score = int(input("Enter marks for " + subj + ": "));
        marks_dict[subj] = score;
    }

    self.student_data["marks"] = marks_dict;

    # Step 2: Ask preference questions
    preferences = {};
    preferences["prefers_sciences"] = input("Do you prefer science-related courses (Medicine, Engineering, etc.)? (yes/no): ");
    preferences["prefers_arts"] = input("Do you enjoy arts/humanities (History, Languages, Law)? (yes/no): ");
    preferences["prefers_teaching"] = input("Would you consider Education/Teaching as a career? (yes/no): ");
    preferences["prefers_business"] = input("Are you interested in Business, Accounting, or Economics? (yes/no): ");
    preferences["study_abroad"] = input("Do you plan to study abroad later? (yes/no): ");
    preferences["community_service"] = input("Are you drawn to careers that involve helping the community (Social Work, Nursing, etc.)? (yes/no): ");
    preferences["preffered_output"]="Calculate and show how you compute the possible aggragate points. Offer career guidance to me on the next steps based on the points. Which famous Kenyan University can i be admitted to and for which courses. Provide a list of all of them with specific courses to consider.";

    self.student_data["preferences"] = preferences;

    # Step 3: Send raw data to LLM (it will handle aggregation + guidance)
    self.process_data(self.student_data);
}

impl GetYourMarks.process_data {
    print("Sending your marks and preferences to the LLM for career guidance...");
    response = give_grade_response(self.student_data);
    print(response);
}




