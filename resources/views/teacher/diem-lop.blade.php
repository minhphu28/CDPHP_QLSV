@extends('layouts.app')

@section('content')
    <div class="roles-permissions">
        <div class="mb-6">
            <div>
                <h2 class="text-gray-700 uppercase font-bold">Bảng điểm: {{ $subject->name }}</h2>
                <h2 class="text-gray-700 uppercase font-bold">Lớp: {{ $grade->class_name }}</h2>
            </div>
        </div>
        <div class="mt-2 mb-5 bg-white rounded border-b-4 border-gray-300">
            <div
                class="flex flex-wrap items-center uppercase text-sm font-semibold bg-gray-600 text-white rounded-tl rounded-tr">
                <div class="w-2/12 px-2 py-3">Họ tên</div>
                <div class="w-2/12 px-2 py-3">Điểm TX</div>
                <div class="w-2/12 px-2 py-3">Điểm GX</div>
                <div class="w-2/12 px-2 py-3">Điểm CX</div>
                <div class="w-2/12 px-2 py-3">Trung Bình</div>
                <div class="w-2/12 px-2 py-3">Hành động</div>
            </div>
            @foreach($students as $student)
                <div class="flex flex-wrap items-center text-gray-700 border-t-2 border-l-4 border-r-4 border-gray-300">
                    <div class="w-2/12 px-2 py-3 text-sm font-semibold text-gray-600 tracking-tight">
                        {{ $student->user->name }}
                    </div>
                    <div class="w-2/12 px-2 py-3 text-sm font-semibold text-gray-600 tracking-tight">
                        {{ $student->diem->first()->diem_tx ?? '-' }}
                    </div>
                    <div class="w-2/12 px-2 py-3 text-sm font-semibold text-gray-600 tracking-tight">
                        {{ $student->diem->first()->diem_gk ?? '-' }}
                    </div>
                    <div class="w-2/12 px-2 py-3 text-sm font-semibold text-gray-600 tracking-tight">
                        {{ $student->diem->first()->diem_hk ?? '-' }}
                    </div>
                    <div class="w-2/12 px-2 py-3 text-sm font-semibold text-gray-600 tracking-tight">
                        {{ $student->diem->first()->tb ?? '-' }}
                    </div>
                    <div class="w-2/12 px-2 py-3 text-sm font-semibold text-gray-600 tracking-tight">
                        <a href="{{ route('teacher.diem.cham-diem', ['subjectId' => $subject->id, 'studentId' => $student->id])}}">
                            <svg class="h-6 w-6 fill-current text-green-600" aria-hidden="true" focusable="false" data-prefix="fas" data-icon="pen-square" class="svg-inline--fa fa-pen-square fa-w-14" role="img" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 448 512"><path fill="currentColor" d="M400 480H48c-26.5 0-48-21.5-48-48V80c0-26.5 21.5-48 48-48h352c26.5 0 48 21.5 48 48v352c0 26.5-21.5 48-48 48zM238.1 177.9L102.4 313.6l-6.3 57.1c-.8 7.6 5.6 14.1 13.3 13.3l57.1-6.3L302.2 242c2.3-2.3 2.3-6.1 0-8.5L246.7 178c-2.5-2.4-6.3-2.4-8.6-.1zM345 165.1L314.9 135c-9.4-9.4-24.6-9.4-33.9 0l-23.1 23.1c-2.3 2.3-2.3 6.1 0 8.5l55.5 55.5c2.3 2.3 6.1 2.3 8.5 0L345 199c9.3-9.3 9.3-24.5 0-33.9z"></path></svg>
                        </a>
                    </div>
                </div>
            @endforeach
        </div>
    </div>
@endsection