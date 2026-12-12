<?php
// tasks table
// Ref: 4-1. Models and Database.pdf pp. 9-15; 3-1. (Optional) Advanced Migrations.pdf pp. 6-7; module2/code/2_ORM/Optional/orm-reference/database/migrations/2026_01_01_000003_create_books_table.php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('tasks', function (Blueprint $table) {
            $table->id();
            // Deleting a project also deletes its tasks
            $table->foreignId('project_id')->constrained()->cascadeOnDelete();
            $table->string('title', 150);
            $table->enum('status', ['todo', 'in_progress', 'done'])->default('todo');
            $table->date('due_date')->nullable();
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('tasks');
    }
};
