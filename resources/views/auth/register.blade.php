@extends('theme.default')

@section('title', 'Register')

@section('content')
    <section class="bg-light p-3 p-md-4 p-xl-5">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-12 col-xxl-11">
                    <div class="card border-light-subtle shadow-sm">
                        <div class="row g-0">
                            <div class="col-12 col-md-6">
                                <img class="img-fluid rounded-start w-100 h-100 object-fit-cover" loading="lazy"
                                    src="logo-img-1.webp" alt="Welcome back you've been missed!">
                            </div>
                            <div class="col-12 col-md-6 d-flex align-items-center justify-content-center">

                                <div class="col-12 col-lg-11 col-xl-10 pt-4">
                                    <div class="card-body p-3 p-md-4 p-xl-5">
                                        <div style="min-height: 60px;">
                                            @if (session('error'))
                                                <div class="alert alert-danger text-center py-2 mb-0">{{ session('error') }}
                                                </div>
                                            @elseif (session('success'))
                                                <div class="alert alert-success text-center py-2 mb-0">
                                                    {{ session('success') }}</div>
                                            @endif
                                        </div>
                                        <div class="row">
                                            <div class="col-12">
                                                <div class="mb-5">
                                                    <h4 class="text-center">Registration Form</h4>
                                                </div>
                                            </div>
                                        </div>



                                        <form action="{{ route('register.post') }}" method="POST">
                                            @csrf
                                            <div class="row gy-3 overflow-hidden">
                                                <div class="col-12">
                                                    <div class="form-floating mb-3 position-relative">
                                                        <input type="text" class="form-control" name="name"
                                                            id="name" placeholder="Enter Your Name"
                                                            value="{{ old('name') }}">
                                                        <label for="name" class="form-label">Name</label>
                                                        @error('name')
                                                            <div class="text-danger small position-absolute">{{ $message }}
                                                            </div>
                                                        @enderror
                                                    </div>
                                                </div>

                                                <div class="col-12">
                                                    <div class="form-floating mb-3 position-relative">
                                                        <input type="email" class="form-control" name="email"
                                                            id="email" placeholder="name@example.com"
                                                            value="{{ old('email') }}">
                                                        <label for="email" class="form-label">Email</label>
                                                        @error('email')
                                                            <div class="text-danger small position-absolute">{{ $message }}
                                                            </div>
                                                        @enderror
                                                    </div>
                                                </div>

                                                <div class="col-12">
                                                    <div class="form-floating mb-3 position-relative">
                                                        <input type="password" class="form-control" name="password"
                                                            id="password" placeholder="Password">
                                                        <label for="password" class="form-label">Password</label>
                                                        @error('password')
                                                            <div class="text-danger small position-absolute">{{ $message }}
                                                            </div>
                                                        @enderror
                                                    </div>
                                                </div>

                                                <div class="col-12">
                                                    <div class="form-floating mb-3 position-relative">
                                                        <input type="password" class="form-control"
                                                            name="password_confirmation" id="password_confirmation"
                                                            placeholder="Confirm password">
                                                        <label for="password_confirmation" class="form-label">Confirm
                                                            Password</label>
                                                        @error('password_confirmation')
                                                            <div class="text-danger small position-absolute">{{ $message }}
                                                            </div>
                                                        @enderror
                                                    </div>
                                                </div>

                                                <div class="col-12">
                                                    <div class="d-grid">
                                                        <button class="btn btn-dark btn-lg" type="submit">Register</button>
                                                    </div>
                                                </div>
                                            </div>
                                        </form>


                                        <div class="row">
                                            <div class="col-12">
                                                <div
                                                    class="d-flex gap-2 gap-md-4 flex-column flex-md-row justify-content-md-center mt-5">
                                                    <a href="{{ route('login') }}"
                                                        class="link-secondary text-decoration-none">Login Here</a>
                                                    <a href="#!" class="link-secondary text-decoration-none">Forgot
                                                        password</a>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
@endsection
