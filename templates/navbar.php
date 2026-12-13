<nav class="navbar navbar-dark bg-primary px-3 px-lg-4 sticky-top">

    <div class="d-flex align-items-center gap-2 min-width-0">
        <button class="btn btn-link text-white d-lg-none p-0 me-1 text-decoration-none"
                id="sidebarToggle"
                type="button"
                aria-label="Buka Menu"
                aria-expanded="false">
            <i class="bi bi-list fs-3"></i>
        </button>

        <span class="navbar-brand mb-0 fs-6 fs-sm-5 text-truncate">
            Sistem Monitoring PAUD
        </span>
    </div>

    <div class="text-white text-end small ms-2 text-truncate" style="max-width: 45vw;">
        <span class="fw-medium"><?= htmlspecialchars($_SESSION['nama'] ?? $_SESSION['username'] ?? ''); ?></span>
        <small class="opacity-75 d-none d-sm-inline">
            (<?= htmlspecialchars($_SESSION['role'] ?? ''); ?>)
        </small>
    </div>

</nav>
<div class="sidebar-backdrop" id="sidebarBackdrop"></div>
