# login_hash_register

Study project from April 2023: register and log in with bcrypt hashes. A Flutter app and a small Flask API that stores users in a JSON file.

**Do not copy this for a real login.** The API gives the password hash to anybody who asks for a user name, and the app itself decides
whether the password is right. A real login sends the password over HTTPS, compares it on the server and answers with a session.

Not maintained. Written with Flutter 3.7.9. Last checked in December 2026 with Flutter 3.47.5: analysis, tests and web build pass, and the API answers register and login.
The app and the API were not tried together again.

## Run

```sh
cd API
pip install flask bcrypt
python noway_jwt.py            # http://localhost:5000, writes users.json
```

```sh
flutter pub get
flutter run --dart-define=API_URL=http://localhost:5000/
```

- Android emulator: use `http://10.0.2.2:5000/`.
- In a browser the calls are blocked, because the API sends no CORS headers.
- On a Mac, AirPlay may already use port 5000.

## Test

```sh
flutter test
```
