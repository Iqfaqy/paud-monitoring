<?php

return [
    'token' => getenv('FONNTE_TOKEN') ?: ($_ENV['FONNTE_TOKEN'] ?? 'Jmys1SHGo1V6uJBRmRop'),
    'endpoint' => getenv('FONNTE_ENDPOINT') ?: ($_ENV['FONNTE_ENDPOINT'] ?? 'https://api.fonnte.com/send')
];
