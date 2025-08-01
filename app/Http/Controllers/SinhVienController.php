<?php

namespace App\Http\Controllers;

use App\Diem;
use App\Student;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class SinhVienController extends Controller
{
    public function xemDiem($studentId) {
        $student = Student::findOrFail($studentId);
        $diems = Diem::where('student_id', $studentId)->get();
        return view('backend.students.xem-diem', compact('diems', 'student'));
    }
}
