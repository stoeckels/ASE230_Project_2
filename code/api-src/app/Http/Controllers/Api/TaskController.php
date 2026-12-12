<?php
// Tasks API
// Ref: 4-1. Models and Database.pdf pp. 24-31; 3-2. (Optional) Eloquent Relationships and Queries.pdf p. 5; module2/code/1_Laravel/5. Bearer Token APIs/student-api1-5/app/Http/Controllers/Api/StudentController.php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Project;
use App\Models\Task;
use Illuminate\Http\Request;

class TaskController extends Controller
{
    // Title required, status and due_date optional
    private function rules(): array
    {
        return [
            'title' => 'required|string|max:150',
            'status' => 'nullable|in:todo,in_progress,done',
            'due_date' => 'nullable|date_format:Y-m-d',
        ];
    }

    // Defaults for missing fields
    private function fields(array $validated): array
    {
        return [
            'title' => $validated['title'],
            'status' => $validated['status'] ?? 'todo',
            'due_date' => $validated['due_date'] ?? null,
        ];
    }

    // GET /api/projects/{project}/tasks
    public function index(Project $project)
    {
        $tasks = $project->tasks()->orderBy('id')->get();

        return response()->json([
            'success' => true,
            'data' => $tasks,
            'count' => $tasks->count(),
        ]);
    }

    // GET /api/tasks/{task}
    public function show(Task $task)
    {
        return response()->json(['success' => true, 'data' => $task]);
    }

    // POST /api/projects/{project}/tasks
    public function store(Request $request, Project $project)
    {
        $validated = $request->validate($this->rules());

        // Sets project_id
        $task = $project->tasks()->create($this->fields($validated));

        return response()->json([
            'success' => true,
            'message' => 'Task created',
            'data' => $task->fresh(),
        ], 201);
    }

    // PUT /api/tasks/{task}
    public function update(Request $request, Task $task)
    {
        $validated = $request->validate($this->rules());

        $task->update($this->fields($validated));

        return response()->json([
            'success' => true,
            'message' => 'Task updated',
            'data' => $task->fresh(),
        ]);
    }

    // DELETE /api/tasks/{task}, token required
    public function destroy(Task $task)
    {
        $task->delete();

        return response()->json([
            'success' => true,
            'message' => 'Task deleted',
            'data' => $task,
        ]);
    }
}
