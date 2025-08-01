<?php

use App\Http\Controllers\SinhVienController;
use App\Http\Controllers\teacher\TeacherDiemController;

/*
|--------------------------------------------------------------------------
| Web Routes
|--------------------------------------------------------------------------
|
| Here is where you can register web routes for your application. These
| routes are loaded by the RouteServiceProvider within a group which
| contains the "web" middleware group. Now create something great!
|
*/

Route::get('/', function () {
    return redirect('/login');
});

Auth::routes();

Route::get('/home', 'HomeController@index')->name('home');
Route::get('/profile', 'HomeController@profile')->name('profile');
Route::get('/profile/edit', 'HomeController@profileEdit')->name('profile.edit');
Route::put('/profile/update', 'HomeController@profileUpdate')->name('profile.update');
Route::get('/profile/changepassword', 'HomeController@changePasswordForm')->name('profile.change.password');
Route::post('/profile/changepassword', 'HomeController@changePassword')->name('profile.changepassword');

Route::group(['middleware' => ['auth', 'role:Admin']], function () {
    Route::get('/roles-permissions', 'RolePermissionController@roles')->name('roles-permissions');
    Route::get('/role-create', 'RolePermissionController@createRole')->name('role.create');
    Route::post('/role-store', 'RolePermissionController@storeRole')->name('role.store');
    Route::get('/role-edit/{id}', 'RolePermissionController@editRole')->name('role.edit');
    Route::put('/role-update/{id}', 'RolePermissionController@updateRole')->name('role.update');

    Route::get('/permission-create', 'RolePermissionController@createPermission')->name('permission.create');
    Route::post('/permission-store', 'RolePermissionController@storePermission')->name('permission.store');
    Route::get('/permission-edit/{id}', 'RolePermissionController@editPermission')->name('permission.edit');
    Route::put('/permission-update/{id}', 'RolePermissionController@updatePermission')->name('permission.update');

    Route::get('assign-subject-to-class/{id}', 'GradeController@assignSubject')->name('class.assign.subject');
    Route::post('assign-subject-to-class/{id}', 'GradeController@storeAssignedSubject')->name('store.class.assign.subject');

    Route::resource('assignrole', 'RoleAssign');
    Route::resource('classes', 'GradeController');
    Route::resource('subject', 'SubjectController');
    Route::resource('teacher', 'TeacherController');
    Route::resource('parents', 'ParentsController');
    Route::resource('student', 'StudentController');
    Route::get('attendance', 'AttendanceController@index')->name('attendance.index');

});

Route::group(['middleware' => ['auth', 'role:Teacher']], function () {
    Route::post('attendance', 'AttendanceController@store')->name('teacher.attendance.store');
    Route::get('attendance-create/{classid}', 'AttendanceController@createByTeacher')->name('teacher.attendance.create');

    Route::prefix('giang-vien')->group( function () {
        Route::get('/quan-ly-diem', [TeacherDiemController::class, 'quanLyDiem'])->name('teacher.diem.quan-ly');
        Route::get('/quan-ly-diem/{subjectId}/{gradeId}', [TeacherDiemController::class, 'diemLop'])->name('teacher.diem.lop');
        Route::get('/cham-diem/{subjectId}/{studentId}', [TeacherDiemController::class, 'chamDiem'])->name('teacher.diem.cham-diem');
        Route::post('/cham-diem/{subjectId}/{studentId}', [TeacherDiemController::class, 'postChamDiem'])->name('teacher.diem.post-cham-diem');
    });
});

Route::group(['middleware' => ['auth', 'role:Parent']], function () {
    Route::get('attendance/{attendance}', 'AttendanceController@show')->name('attendance.show');
    Route::get('parent/xem-diem/{studentId}', [SinhVienController::class, 'xemDiem'])->name('parent.xem-diem');
});


Route::group(['middleware' => ['auth', 'role:Student']], function () {
    Route::get('sinh-vien/xem-diem/{studentId}', [SinhVienController::class, 'xemDiem'])->name('sinh-vien.xem-diem');
});
