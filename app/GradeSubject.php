<?php

namespace App;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class GradeSubject extends Model
{
    use HasFactory;

    protected $table = 'grade_subject';

    protected $fillable = [
        'grade_id',
        'subject_id',
    ];

    public function grade() 
    {
        return $this->belongsTo(Grade::class, 'grade_id');
    }
    public function subject() 
    {
        return $this->belongsTo(Subject::class, 'subject_id');
    }
}
