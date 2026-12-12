<?php
// Task model
// Ref: 4-1. Models and Database.pdf pp. 7-8, 22-23; 3-2. (Optional) Eloquent Relationships and Queries.pdf pp. 3-5; module2/code/2_ORM/Optional/orm-reference/app/Models/Book.php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class Task extends Model
{
    protected $fillable = ['title', 'status', 'due_date'];

    public function project(): BelongsTo
    {
        return $this->belongsTo(Project::class);
    }
}
