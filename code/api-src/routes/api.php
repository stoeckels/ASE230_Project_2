<?php
// API routes (/api prefix)
// Ref: 3. Routes and Controllers.pdf pp. 3-7, 11; 4-1. Models and Database.pdf pp. 32-33; 5-1. Bearer Token APIs.pdf pp. 19-21; module2/code/1_Laravel/5. Bearer Token APIs/student-api1-5/routes/api.php

use App\Http\Controllers\Api\AuthController;
use App\Http\Controllers\Api\ProjectController;
use App\Http\Controllers\Api\TaskController;
use Illuminate\Support\Facades\Route;

// Login (named login so a missing token gives 401, not 500)
Route::post('/login', [AuthController::class, 'login'])->name('login');

// Projects
Route::get('/projects', [ProjectController::class, 'index']);
Route::get('/projects/{project}', [ProjectController::class, 'show']);
Route::post('/projects', [ProjectController::class, 'store']);
Route::put('/projects/{project}', [ProjectController::class, 'update']);

// Tasks
Route::get('/projects/{project}/tasks', [TaskController::class, 'index']);
Route::get('/tasks/{task}', [TaskController::class, 'show']);
Route::post('/projects/{project}/tasks', [TaskController::class, 'store']);
Route::put('/tasks/{task}', [TaskController::class, 'update']);

// Token required
Route::middleware('auth:sanctum')->group(function () {
    Route::post('/logout', [AuthController::class, 'logout']);
    Route::delete('/projects/{project}', [ProjectController::class, 'destroy']);
    Route::delete('/tasks/{task}', [TaskController::class, 'destroy']);
});
