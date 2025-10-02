import from byllm.llm { Model }

glob llm = Model(model_name="gemini/gemini-2.0-flash", verbose=False);

def give_grade_response(student_data: dict) -> str by llm();

obj Exam {
    # has marks: dict;
    has student_data: dict;

    def checkMarks;
}

obj GetYourMarks (Exam) {
    # has marks:dict; 
    has student_data: dict; 

    def init;
    override def checkMarks;

    def process_data(student_data: dict);
}

with entry {
    mark = GetYourMarks(); 
    mark.checkMarks();
}
