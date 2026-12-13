<?php

if (!class_exists('PaudDbSessionHandler')) {
    class PaudDbSessionHandler implements SessionHandlerInterface
    {
        private $conn;

        public function __construct($conn)
        {
            $this->conn = $conn;
            @mysqli_query(
                $this->conn,
                "CREATE TABLE IF NOT EXISTS `sessions` (
                    `id` VARCHAR(128) NOT NULL PRIMARY KEY,
                    `data` MEDIUMTEXT NOT NULL,
                    `timestamp` INT UNSIGNED NOT NULL,
                    INDEX `idx_sessions_timestamp` (`timestamp`)
                ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4"
            );
        }

        public function open(string $path, string $name): bool
        {
            return true;
        }

        public function close(): bool
        {
            return true;
        }

        public function read(string $id): string|false
        {
            $stmt = @mysqli_prepare($this->conn, "SELECT data FROM sessions WHERE id = ? LIMIT 1");
            if (!$stmt) {
                return '';
            }
            mysqli_stmt_bind_param($stmt, "s", $id);
            mysqli_stmt_execute($stmt);
            $res = mysqli_stmt_get_result($stmt);
            $row = $res ? mysqli_fetch_assoc($res) : null;
            mysqli_stmt_close($stmt);
            return $row ? (string) $row['data'] : '';
        }

        public function write(string $id, string $data): bool
        {
            $ts = time();
            $stmt = @mysqli_prepare(
                $this->conn,
                "REPLACE INTO sessions (id, data, timestamp) VALUES (?, ?, ?)"
            );
            if (!$stmt) {
                return false;
            }
            mysqli_stmt_bind_param($stmt, "ssi", $id, $data, $ts);
            $ok = mysqli_stmt_execute($stmt);
            mysqli_stmt_close($stmt);
            return $ok;
        }

        public function destroy(string $id): bool
        {
            $stmt = @mysqli_prepare($this->conn, "DELETE FROM sessions WHERE id = ?");
            if (!$stmt) {
                return false;
            }
            mysqli_stmt_bind_param($stmt, "s", $id);
            $ok = mysqli_stmt_execute($stmt);
            mysqli_stmt_close($stmt);
            return $ok;
        }

        public function gc(int $max_lifetime): int|false
        {
            $cutoff = time() - $max_lifetime;
            $stmt = @mysqli_prepare($this->conn, "DELETE FROM sessions WHERE timestamp < ?");
            if (!$stmt) {
                return false;
            }
            mysqli_stmt_bind_param($stmt, "i", $cutoff);
            mysqli_stmt_execute($stmt);
            $affected = mysqli_stmt_affected_rows($stmt);
            mysqli_stmt_close($stmt);
            return $affected;
        }
    }
}

function register_vercel_session_handler(): void
{
    if (session_status() !== PHP_SESSION_NONE) {
        return;
    }

    $isVercel = getenv('VERCEL') || getenv('DB_HOST') || isset($_ENV['VERCEL']) || isset($_ENV['DB_HOST']);
    if (!$isVercel) {
        return;
    }

    try {
        require __DIR__ . '/database.php';
        if (isset($conn) && $conn instanceof mysqli) {
            $handler = new PaudDbSessionHandler($conn);
            session_set_save_handler($handler, true);
        }
    } catch (Throwable $e) {
        // Fallback ke session bawaan PHP jika koneksi DB belum dikonfigurasi
    }
}
