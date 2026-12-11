<?php
// INCOMPLETE LEARNING EXAMPLE: no authentication implementation is provided.
// TODO: login(): validate the credentials, check them against the users table,
//       create a Sanctum token, and return it as JSON; return 401 for wrong credentials.
// TODO: logout(): delete the token that was used for the current request.
// Write this implementation yourself; this stub never authorizes a request.

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;

class AuthController extends Controller
{
    public function login()
    {
        throw new \LogicException('TODO: implement login with Sanctum.');
    }

    public function logout()
    {
        throw new \LogicException('TODO: implement logout.');
    }
}
