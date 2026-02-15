<?php

namespace App\Traits;

trait ResponseTrait
{
    public function errors($m, $code, $errors)
    {
        echo "console.log('hotfix in master');";
    }
}
