<?php

declare(strict_types=1);

function segitiga(int $n): void {
	for ($i = 1; $i < $n; $i++) {
		// spasi dicetak sebanyak n - iterasi
		echo str_repeat(' ', $n - $i);
		// * dicetak sebanyak iterasi
		echo str_repeat('*', $i);
		echo "\n";
	}

	for ($i = $n; $i > 0; $i--) {
		echo str_repeat(' ', $n - $i);
		echo str_repeat('*', $i);
		echo "\n";
	}
}

segitiga(5);
