<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;

class ProfileController extends Controller
{
    public function show(Request $request)
    {
        return response()->json($this->data($request->user()));
    }

    public function update(Request $request)
    {
        $data = $request->validate([
            'phone' => ['required', 'string', 'max:20', 'regex:/^\+?[0-9 \-]{8,20}$/'],
            'address' => ['required', 'string', 'max:255'],
            'photo' => ['nullable', 'file', 'mimes:jpg,jpeg,png,webp', 'max:2048'],
        ], [
            'phone.required' => 'No. telepon wajib diisi.',
            'phone.regex' => 'No. telepon tidak valid.',
            'address.required' => 'Alamat wajib diisi.',
            'photo.uploaded' => 'Foto gagal diunggah. Ukuran maksimal 2 MB.',
            'photo.mimes' => 'Foto harus JPG, PNG, atau WEBP.',
            'photo.max' => 'Ukuran foto maksimal 2 MB.',
        ]);

        $user = $request->user();
        $oldPhoto = $user->photo_path;
        $changes = ['phone' => $data['phone'], 'address' => $data['address']];
        if ($request->hasFile('photo')) {
            $changes['photo_path'] = $request->file('photo')->store('profile-photos', 'local');
        }
        $user->update($changes);

        if (isset($changes['photo_path']) && $oldPhoto) {
            Storage::disk('local')->delete($oldPhoto);
        }

        return response()->json($this->data($user));
    }

    private function data(User $user): array
    {
        $path = $user->photo_path;

        return [
            'name' => $user->name,
            'email' => $user->email,
            'phone' => $user->phone,
            'address' => $user->address,
            'photo' => $path && Storage::disk('local')->exists($path)
                ? base64_encode(Storage::disk('local')->get($path))
                : null,
        ];
    }
}
