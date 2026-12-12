<?php
// Sample data
// Ref: 4-2. run1-4.sh.pdf pp. 30-34; 3-2. (Optional) Eloquent Relationships and Queries.pdf p. 5; module2/code/1_Laravel/5. Bearer Token APIs/student-api1-5/database/seeders/StudentSeeder.php

namespace Database\Seeders;

use App\Models\Project;
use Illuminate\Database\Seeder;

class ProjectSeeder extends Seeder
{
    public function run(): void
    {
        $projects = [
            [
                'name' => 'Website Redesign',
                'description' => 'Refresh the company landing page',
                'tasks' => [
                    ['title' => 'Create wireframes', 'status' => 'done', 'due_date' => '2026-10-01'],
                    ['title' => 'Write landing page copy', 'status' => 'in_progress', 'due_date' => '2026-10-15'],
                ],
            ],
            [
                'name' => 'Mobile App',
                'description' => 'Build the first version of the iOS app',
                'tasks' => [
                    ['title' => 'Set up Xcode project', 'status' => 'todo', 'due_date' => null],
                ],
            ],
        ];

        foreach ($projects as $data) {
            $project = Project::firstOrCreate(
                ['name' => $data['name']],
                ['description' => $data['description']]
            );

            foreach ($data['tasks'] as $task) {
                $project->tasks()->firstOrCreate(['title' => $task['title']], $task);
            }
        }

        echo "Sample projects ready: " . count($projects) . "\n";
    }
}
