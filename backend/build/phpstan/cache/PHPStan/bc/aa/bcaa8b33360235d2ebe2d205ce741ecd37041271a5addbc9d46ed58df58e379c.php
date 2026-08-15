<?php declare(strict_types = 1);

// odsl-C:\OPTIZAWORKS\Afla confience\backend\app\Domain\Stock\Models\TransferStatus.php-PHPStan\BetterReflection\Reflection\ReflectionClass-App\Domain\Stock\Models\TransferStatus
return \PHPStan\Cache\CacheItem::__set_state(array(
   'variableKey' => 'v2-6.70.0.3-8.3.22-f66b03fe04c359c4328203ee48b3be4623a4dfb6b40f2b1f5a61cd9f7c712801',
   'data' => 
  array (
    'locatedSource' => 
    array (
      'class' => 'PHPStan\\BetterReflection\\SourceLocator\\Located\\LocatedSource',
      'data' => 
      array (
        'name' => 'App\\Domain\\Stock\\Models\\TransferStatus',
        'filename' => 'C:/OPTIZAWORKS/Afla confience/backend/app/Domain/Stock/Models/TransferStatus.php',
      ),
    ),
    'namespace' => 'App\\Domain\\Stock\\Models',
    'name' => 'App\\Domain\\Stock\\Models\\TransferStatus',
    'shortName' => 'TransferStatus',
    'isInterface' => false,
    'isTrait' => false,
    'isEnum' => false,
    'isBackedEnum' => false,
    'modifiers' => 0,
    'docComment' => '/**
 * @property int $id
 * @property string $code
 * @property string $name
 */',
    'attributes' => 
    array (
    ),
    'startLine' => 14,
    'endLine' => 32,
    'startColumn' => 1,
    'endColumn' => 1,
    'parentClassName' => 'Illuminate\\Database\\Eloquent\\Model',
    'implementsClassNames' => 
    array (
    ),
    'traitClassNames' => 
    array (
    ),
    'immediateConstants' => 
    array (
      'REQUESTED' => 
      array (
        'declaringClassName' => 'App\\Domain\\Stock\\Models\\TransferStatus',
        'implementingClassName' => 'App\\Domain\\Stock\\Models\\TransferStatus',
        'name' => 'REQUESTED',
        'modifiers' => 1,
        'type' => NULL,
        'value' => 
        array (
          'code' => '\'requested\'',
          'attributes' => 
          array (
            'startLine' => 17,
            'endLine' => 17,
            'startTokenPos' => 42,
            'startFilePos' => 345,
            'endTokenPos' => 42,
            'endFilePos' => 355,
          ),
        ),
        'docComment' => '/** Demandé par un lieu, en attente d\'accord — aucune marchandise déplacée. */',
        'attributes' => 
        array (
        ),
        'startLine' => 17,
        'endLine' => 17,
        'startColumn' => 5,
        'endColumn' => 41,
      ),
      'REFUSED' => 
      array (
        'declaringClassName' => 'App\\Domain\\Stock\\Models\\TransferStatus',
        'implementingClassName' => 'App\\Domain\\Stock\\Models\\TransferStatus',
        'name' => 'REFUSED',
        'modifiers' => 1,
        'type' => NULL,
        'value' => 
        array (
          'code' => '\'refused\'',
          'attributes' => 
          array (
            'startLine' => 20,
            'endLine' => 20,
            'startTokenPos' => 55,
            'startFilePos' => 432,
            'endTokenPos' => 55,
            'endFilePos' => 440,
          ),
        ),
        'docComment' => '/** Demande refusée par la direction. */',
        'attributes' => 
        array (
        ),
        'startLine' => 20,
        'endLine' => 20,
        'startColumn' => 5,
        'endColumn' => 37,
      ),
      'IN_TRANSIT' => 
      array (
        'declaringClassName' => 'App\\Domain\\Stock\\Models\\TransferStatus',
        'implementingClassName' => 'App\\Domain\\Stock\\Models\\TransferStatus',
        'name' => 'IN_TRANSIT',
        'modifiers' => 1,
        'type' => NULL,
        'value' => 
        array (
          'code' => '\'in_transit\'',
          'attributes' => 
          array (
            'startLine' => 22,
            'endLine' => 22,
            'startTokenPos' => 66,
            'startFilePos' => 474,
            'endTokenPos' => 66,
            'endFilePos' => 485,
          ),
        ),
        'docComment' => NULL,
        'attributes' => 
        array (
        ),
        'startLine' => 22,
        'endLine' => 22,
        'startColumn' => 5,
        'endColumn' => 43,
      ),
      'RECEIVED' => 
      array (
        'declaringClassName' => 'App\\Domain\\Stock\\Models\\TransferStatus',
        'implementingClassName' => 'App\\Domain\\Stock\\Models\\TransferStatus',
        'name' => 'RECEIVED',
        'modifiers' => 1,
        'type' => NULL,
        'value' => 
        array (
          'code' => '\'received\'',
          'attributes' => 
          array (
            'startLine' => 24,
            'endLine' => 24,
            'startTokenPos' => 77,
            'startFilePos' => 517,
            'endTokenPos' => 77,
            'endFilePos' => 526,
          ),
        ),
        'docComment' => NULL,
        'attributes' => 
        array (
        ),
        'startLine' => 24,
        'endLine' => 24,
        'startColumn' => 5,
        'endColumn' => 39,
      ),
      'CANCELLED' => 
      array (
        'declaringClassName' => 'App\\Domain\\Stock\\Models\\TransferStatus',
        'implementingClassName' => 'App\\Domain\\Stock\\Models\\TransferStatus',
        'name' => 'CANCELLED',
        'modifiers' => 1,
        'type' => NULL,
        'value' => 
        array (
          'code' => '\'cancelled\'',
          'attributes' => 
          array (
            'startLine' => 26,
            'endLine' => 26,
            'startTokenPos' => 88,
            'startFilePos' => 559,
            'endTokenPos' => 88,
            'endFilePos' => 569,
          ),
        ),
        'docComment' => NULL,
        'attributes' => 
        array (
        ),
        'startLine' => 26,
        'endLine' => 26,
        'startColumn' => 5,
        'endColumn' => 41,
      ),
    ),
    'immediateProperties' => 
    array (
      'fillable' => 
      array (
        'declaringClassName' => 'App\\Domain\\Stock\\Models\\TransferStatus',
        'implementingClassName' => 'App\\Domain\\Stock\\Models\\TransferStatus',
        'name' => 'fillable',
        'modifiers' => 2,
        'type' => NULL,
        'default' => 
        array (
          'code' => '[\'code\', \'name\']',
          'attributes' => 
          array (
            'startLine' => 28,
            'endLine' => 31,
            'startTokenPos' => 97,
            'startFilePos' => 599,
            'endTokenPos' => 105,
            'endFilePos' => 637,
          ),
        ),
        'docComment' => NULL,
        'attributes' => 
        array (
        ),
        'startLine' => 28,
        'endLine' => 31,
        'startColumn' => 5,
        'endColumn' => 6,
        'isPromoted' => false,
        'declaredAtCompileTime' => true,
        'immediateVirtual' => false,
        'immediateHooks' => 
        array (
        ),
      ),
    ),
    'immediateMethods' => 
    array (
    ),
    'traitsData' => 
    array (
      'aliases' => 
      array (
      ),
      'modifiers' => 
      array (
      ),
      'precedences' => 
      array (
      ),
      'hashes' => 
      array (
      ),
    ),
  ),
));