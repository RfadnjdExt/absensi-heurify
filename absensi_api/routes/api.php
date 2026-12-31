<?php use App\Models\User; use Illuminate\Http\Request; use Illuminate\Support\Facades\Hash; use Illuminate\Support\Facades\Route; $userData = fn (User $user) => [ "id" => (string) $user->id, "employeeId" => $user->employee_id, "email" => $user->email, "fullName" => $user->name, "role" => $user->role ?? "employee", "department" => "-", "avatarUrl" => null, "isBiometricEnabled" => (bool) $user->is_biometric_enabled, "createdAt" => $user->created_at->toIso8601String(), "updatedAt" => $user->updated_at->toIso8601String(), ]; Route::post("/auth/register", function (Request $request) { $data = $request->validate([ "employee_id" => ["required", "string", "max:50", "not_regex:/@/", "unique:users,employee_id"], "name" => ["required", "string", "max:100"], "password" => ["required", "string", "min:4", "max:100"], "email" => ["required", "email", "max:255", "unique:users,email"], "address" => ["required", "string", "max:255"], ], [ "employee_id.unique" => "ID karyawan sudah terdaftar.", "email.unique" => "Email sudah terdaftar.", "email.email" => "Format email tidak valid.", "employee_id.not_regex" => "ID karyawan tidak boleh memakai tanda @.", "address.required" => "Alamat wajib diisi.", "password.min" => "Kata sandi minimal 4 karakter.", ]); User::create([ "employee_id" => $data["employee_id"], "name" => $data["name"], "email" => $data["email"], "role" => "employee", "password" => $data["password"], "address" => $data["address"], ]); return response()->json(["success" => true, "message" => "Pendaftaran berhasil."], 201); })->middleware("throttle:10,1"); Route::post("/auth/login", function (Request $request) use ($userData) { $request->validate(["employee_id" => "required|string", "password" => "required|string"]); $user = User::where("employee_id", $request->employee_id)->orWhere("email", $request->employee_id)->first(); if (! $user || ! Hash::check($request->password, $user->password)) { return response()->json(["message" => "ID atau kata sandi salah."], 401); } $token = $user->createToken("auth_token")->plainTextToken; return response()->json(["message" => "Login berhasil", "token" => $token, "user" => $userData($user)]); })->middleware("throttle:10,1"); Route::middleware("auth:sanctum")->group(function () use ($userData) { Route::get("/auth/me", fn (Request $request) => response()->json($userData($request->user()))); });

Route::middleware("auth:sanctum")->group(function () {
    Route::get("/attendance/history", function (Request $request) {
        $records = \Illuminate\Support\Facades\DB::table("attendances")
            ->where("user_id", $request->user()->id)
            ->orderByDesc("id")->limit(50)->get()
            ->map(fn ($r) => [
                "type" => $r->type,
                "time" => \Illuminate\Support\Carbon::parse($r->created_at, "UTC")->toIso8601String(),
            ]);
        return response()->json(["records" => $records]);
    });

    Route::post("/attendance/clock", function (Request $request) {
        $data = $request->validate(["type" => "required|in:in,out"]);
        $table = \Illuminate\Support\Facades\DB::table("attendances");
        $last = (clone $table)->where("user_id", $request->user()->id)
            ->where("created_at", ">=", now("Asia/Jakarta")->startOfDay()->utc())
            ->orderByDesc("id")->first();
        $isIn = $last && $last->type === "in";
        if (($data["type"] === "in") === $isIn) {
            return response()->json(["message" => $isIn ? "Kamu sudah Clock In." : "Kamu belum Clock In."], 422);
        }
        $table->insert(["user_id" => $request->user()->id, "type" => $data["type"], "created_at" => now()->utc()]);
        return response()->json(["message" => "Tersimpan"], 201);
    });
});
$quietCheckIn = function (Request $request) {
    $data = $request->validate([
        'employee_id' => 'nullable|string|max:50',
        'to_employee_id' => 'nullable|string|max:50',
        'mood' => 'nullable|string|max:30',
        'message' => 'nullable|string|max:500',
    ]);
    $id = \Illuminate\Support\Facades\DB::table('quiet_check_ins')->insertGetId([
        'user_id' => $request->user()->id,
        'employee_id' => $data['employee_id'] ?? $request->user()->employee_id,
        'to_employee_id' => $data['to_employee_id'] ?? null,
        'mood' => $data['mood'] ?? null,
        'message' => $data['message'] ?? null,
        'created_at' => now(),
        'updated_at' => now(),
    ]);
    return response()->json([
        'success' => true,
        'message' => 'Quiet Check-In terkirim.',
        'id' => $id,
    ], 201);
};

Route::middleware('auth:sanctum')->group(function () use ($quietCheckIn) {
    Route::post('/buddy-checkin', $quietCheckIn);
    Route::post('/rhythm/quiet-checkin', $quietCheckIn);
    Route::post('/quiet-check-in', $quietCheckIn);
});

require __DIR__.'/checkin_routes.php';
