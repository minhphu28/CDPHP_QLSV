<?php

namespace App\Http\Controllers\teacher;

use App\Diem;
use App\Grade;
use App\Http\Controllers\Controller;
use App\Student;
use App\Subject;
use App\Teacher;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class TeacherDiemController extends Controller
{
    public function quanLyDiem()
    {
        $teacher_id = Auth::user()->teacher->id;

        $teacher = Teacher::findOrFail($teacher_id);
        return view('teacher.quan-li-diem', compact('teacher'));
    }

    public function diemLop($subjectId, $gradeId)
    {
        $grade = Grade::findOrFail($gradeId);
        $subject = Subject::findOrFail($subjectId);

        $students = Student::with([
            'diem' => function ($query) use ($subjectId) {
                $query->where('subject_id', $subjectId);
            }
        ])
            ->where('class_id', $gradeId)
            ->get();

        return view('teacher.diem-lop', compact('grade', 'subject', 'students'));
    }

    public function chamDiem($subjectId, $studentId)
    {
        $student = Student::findOrFail($studentId);
        $subject = Subject::findOrFail($subjectId);

        return view('teacher.cham-diem', compact('student', 'subject'));
    }

    public function postChamDiem($subjectId, $studentId, Request $request)
    {
        $request->validate([
            'diem_tx' => 'required|numeric|min:0|max:10',
            'diem_gk' => 'required|numeric|min:0|max:10',
            'diem_hk' => 'required|numeric|min:0|max:10',
        ]);

        $diemTx = $request->input('diem_tx');
        $diemGk = $request->input('diem_gk');
        $diemHk = $request->input('diem_hk');

        $diemTb = round(($diemTx + $diemGk*2 + $diemHk*3) / 6, 2);

        $diem = Diem::updateOrCreate(
            [
                'subject_id' => $subjectId,
                'student_id' => $studentId
            ],
            [
                'subject_id' => $subjectId,
                'student_id' => $studentId,
                'teacher_id' => Auth::user()->teacher->id,
                'diem_tx' => $diemTx,
                'diem_gk' => $diemGk,
                'diem_hk' => $diemHk,
                'tb' => $diemTb
            ]
        );

        $student = Student::findOrFail($studentId);

        return redirect()->route('teacher.diem.lop', ['subjectId' => $subjectId, 'gradeId' => $student->class->id] );
    }
}
