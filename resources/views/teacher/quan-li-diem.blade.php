@extends('layouts.app')

@section('content')
    <div class="roles-permissions">
        <div class="flex items-center justify-between mb-6">
            <div>
                <h2 class="text-gray-700 uppercase font-bold">Quản lý điểm</h2>
            </div>
        </div>
        @foreach($teacher->subjects as $subject)
            <p class="mb-0"><strong>Môn học:</strong> {{ $subject->name }}</p>
            <div class="mt-2 mb-5 bg-white rounded border-b-4 border-gray-300">
                <div
                    class="flex flex-wrap items-center uppercase text-sm font-semibold bg-gray-600 text-white rounded-tl rounded-tr">
                    <div class="w-3/12 px-4 py-3">Lớp</div>
                    <div class="w-3/12 px-4 py-3">Sĩ số sinh viên</div>
                    <div class="w-2/12 px-4 py-3 text-right">Hành động</div>
                </div>
                @foreach($subject->grades as $grade)
                    <div class="flex flex-wrap items-center text-gray-700 border-t-2 border-l-4 border-r-4 border-gray-300">
                        <div class="w-3/12 px-4 py-3 text-sm font-semibold text-gray-600 tracking-tight">
                            {{ $grade->class_name ?? 'Không có tên lớp' }}
                        </div>
                        <div class="w-3/12 px-4 py-3 text-sm font-semibold text-gray-600 tracking-tight">
                            {{ count($grade->students) }}
                        </div>
                        <div class="w-2/12 flex items-center justify-end px-3">
                            <a href="{{ route('teacher.diem.lop', ['subjectId' => $subject->id, 'gradeId' => $grade->id])}}"
                                class="ml-1 bg-blue-600 block p-1 border border-blue-600 rounded-sm" title="View Profile">
                                <svg class="h-3 w-3 fill-current text-gray-100" aria-hidden="true" focusable="false"
                                    data-prefix="far" data-icon="eye" class="svg-inline--fa fa-eye fa-w-18" role="img"
                                    xmlns="http://www.w3.org/2000/svg" viewBox="0 0 576 512">
                                    <path fill="currentColor"
                                        d="M288 144a110.94 110.94 0 0 0-31.24 5 55.4 55.4 0 0 1 7.24 27 56 56 0 0 1-56 56 55.4 55.4 0 0 1-27-7.24A111.71 111.71 0 1 0 288 144zm284.52 97.4C518.29 135.59 410.93 64 288 64S57.68 135.64 3.48 241.41a32.35 32.35 0 0 0 0 29.19C57.71 376.41 165.07 448 288 448s230.32-71.64 284.52-177.41a32.35 32.35 0 0 0 0-29.19zM288 400c-98.65 0-189.09-55-237.93-144C98.91 167 189.34 112 288 112s189.09 55 237.93 144C477.1 345 386.66 400 288 400z">
                                    </path>
                                </svg>
                            </a>
                        </div>
                    </div>
                @endforeach
            </div>
        @endforeach
    </div>
@endsection