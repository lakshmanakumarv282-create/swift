class StudentProfile {
    let name: String
    var semester: Int

    init(name: String, semester: Int) {
        self.name = name
        self.semester = semester
    }

    func advanceSemester() {
        semester += 1
    }
}

let student = StudentProfile(name: "Arun", semester: 3)
student.advanceSemester()
print(student.name, student.semester)
