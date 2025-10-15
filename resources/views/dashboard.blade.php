@extends('theme.default')

@section("title","Login")

@section('content')
    <div>
        <nav class="navbar navbar-expand-lg bg-body-tertiary">
            <div class="container-fluid">
                <a class="navbar-brand" href="#">Laravel</a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse"
                    data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent"
                    aria-expanded="false" aria-label="Toggle navigation">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="navbarSupportedContent">
                    <ul class="navbar-nav ms-auto mb-2 mb-lg-0">
                        <li class="nav-item">
                            <a class="nav-link active" href="#">{{ auth()->user()->name }}</a>
                        </li>
                    </ul>
                    <form action="{{ route('logout') }}" method="GET">
                        @csrf
                        <button class="btn btn-outline-success" href="{{ route('logout') }}" type="submit">Logout</button>
                    </form>
                        
                </div>
            </div>
        </nav>

        <div class="container mt-4">
            <div class="card">
                <div class="card-header">Dashboard</div>
                <div class="card-body">
                    @session('success')
                     <div class="alert alert-success">{{ $value }}</div>   
                    @endsession

                    <h2>Hello {{ auth()->user()->name }}</h2>
                </div>
            </div>
        </div>
    
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
@endsection
  