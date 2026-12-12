<?php
// Demo user for login
// Ref: 5-2. run1-5.sh.pdf pp. 5, 12; module2/code/1_Laravel/5. Bearer Token APIs/student-api1-5/database/seeders/UserSeeder.php

namespace Database\Seeders;

use App\Models\User;
use Illuminate\Database\Seeder;

class UserSeeder extends Seeder
{
    public function run(): void
    {
        User::firstOrCreate(
            ['email' => 'demo@projecttracker.test'],
            ['name' => 'Demo User', 'password' => 'demo-password']
        );

        echo "Demo user ready: demo@projecttracker.test\n";
    }
}
