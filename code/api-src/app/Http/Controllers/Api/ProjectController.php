<?php
// Projects API
// Ref: 4-1. Models and Database.pdf pp. 24-31; 2. Eloquent Basics.pdf pp. 5-6, 10; module2/code/1_Laravel/5. Bearer Token APIs/student-api1-5/app/Http/Controllers/Api/StudentController.php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Project;
use Illuminate\Http\Request;

class ProjectController extends Controller
{
    // Name required, description optional
    private function rules(): array
    {
        return [
            'name' => 'required|string|max:100',
            'description' => 'nullable|string',
        ];
    }

    // GET /api/projects
    public function index()
    {
        $projects = Project::orderBy('id')->get();

        return response()->json([
            'success' => true,
            'data' => $projects,
            'count' => $projects->count(),
        ]);
    }

    // GET /api/projects/{project}
    public function show(Project $project)
    {
        return response()->json(['success' => true, 'data' => $project]);
    }

    // POST /api/projects
    public function store(Request $request)
    {
        $validated = $request->validate($this->rules());

        $project = Project::create($validated);

        return response()->json([
            'success' => true,
            'message' => 'Project created',
            'data' => $project->fresh(),
        ], 201);
    }

    // PUT /api/projects/{project}
    public function update(Request $request, Project $project)
    {
        $validated = $request->validate($this->rules());

        // Missing description becomes null
        $project->update([
            'name' => $validated['name'],
            'description' => $validated['description'] ?? null,
        ]);

        return response()->json([
            'success' => true,
            'message' => 'Project updated',
            'data' => $project->fresh(),
        ]);
    }

    // DELETE /api/projects/{project}, token required
    public function destroy(Project $project)
    {
        // Also deletes its tasks
        $project->delete();

        return response()->json([
            'success' => true,
            'message' => 'Project deleted',
            'data' => $project,
        ]);
    }
}
