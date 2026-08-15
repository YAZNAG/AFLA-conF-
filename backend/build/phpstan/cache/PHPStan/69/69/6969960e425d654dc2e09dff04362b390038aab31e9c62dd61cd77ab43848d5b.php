<?php declare(strict_types = 1);

// odsl-C:\OPTIZAWORKS\Afla confience\backend\app\Domain\Payments\Models\BankTransaction.php-PHPStan\BetterReflection\Reflection\ReflectionClass-App\Domain\Payments\Models\BankTransaction
return \PHPStan\Cache\CacheItem::__set_state(array(
   'variableKey' => 'v2-6.70.0.3-8.3.22-a5fa27e74bb6b35e34947cfe3a6c71a9c35cef0eb8847940ee3613e002ec50d5',
   'data' => 
  array (
    'locatedSource' => 
    array (
      'class' => 'PHPStan\\BetterReflection\\SourceLocator\\Located\\LocatedSource',
      'data' => 
      array (
        'name' => 'App\\Domain\\Payments\\Models\\BankTransaction',
        'filename' => 'C:/OPTIZAWORKS/Afla confience/backend/app/Domain/Payments/Models/BankTransaction.php',
      ),
    ),
    'namespace' => 'App\\Domain\\Payments\\Models',
    'name' => 'App\\Domain\\Payments\\Models\\BankTransaction',
    'shortName' => 'BankTransaction',
    'isInterface' => false,
    'isTrait' => false,
    'isEnum' => false,
    'isBackedEnum' => false,
    'modifiers' => 32,
    'docComment' => NULL,
    'attributes' => 
    array (
    ),
    'startLine' => 12,
    'endLine' => 52,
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
      'TYPES' => 
      array (
        'declaringClassName' => 'App\\Domain\\Payments\\Models\\BankTransaction',
        'implementingClassName' => 'App\\Domain\\Payments\\Models\\BankTransaction',
        'name' => 'TYPES',
        'modifiers' => 1,
        'type' => NULL,
        'value' => 
        array (
          'code' => '[\'deposit\', \'withdrawal\', \'cheque_in\', \'cheque_out\', \'transfer\', \'fee\', \'other\']',
          'attributes' => 
          array (
            'startLine' => 15,
            'endLine' => 15,
            'startTokenPos' => 57,
            'startFilePos' => 352,
            'endTokenPos' => 77,
            'endFilePos' => 431,
          ),
        ),
        'docComment' => '/** Types de mouvement acceptés par l\'API. */',
        'attributes' => 
        array (
        ),
        'startLine' => 15,
        'endLine' => 15,
        'startColumn' => 5,
        'endColumn' => 106,
      ),
    ),
    'immediateProperties' => 
    array (
      'fillable' => 
      array (
        'declaringClassName' => 'App\\Domain\\Payments\\Models\\BankTransaction',
        'implementingClassName' => 'App\\Domain\\Payments\\Models\\BankTransaction',
        'name' => 'fillable',
        'modifiers' => 2,
        'type' => NULL,
        'default' => 
        array (
          'code' => '[\'bank_account_id\', \'warehouse_id\', \'direction\', \'type\', \'amount\', \'label\', \'reference\', \'transaction_date\', \'cheque_id\', \'created_by\']',
          'attributes' => 
          array (
            'startLine' => 17,
            'endLine' => 28,
            'startTokenPos' => 86,
            'startFilePos' => 461,
            'endTokenPos' => 118,
            'endFilePos' => 682,
          ),
        ),
        'docComment' => NULL,
        'attributes' => 
        array (
        ),
        'startLine' => 17,
        'endLine' => 28,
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
      'casts' => 
      array (
        'name' => 'casts',
        'parameters' => 
        array (
        ),
        'returnsReference' => false,
        'returnType' => 
        array (
          'class' => 'PHPStan\\BetterReflection\\Reflection\\ReflectionNamedType',
          'data' => 
          array (
            'name' => 'array',
            'isIdentifier' => true,
          ),
        ),
        'attributes' => 
        array (
        ),
        'docComment' => NULL,
        'startLine' => 30,
        'endLine' => 36,
        'startColumn' => 5,
        'endColumn' => 5,
        'couldThrow' => false,
        'isClosure' => false,
        'isGenerator' => false,
        'isVariadic' => false,
        'modifiers' => 2,
        'namespace' => 'App\\Domain\\Payments\\Models',
        'declaringClassName' => 'App\\Domain\\Payments\\Models\\BankTransaction',
        'implementingClassName' => 'App\\Domain\\Payments\\Models\\BankTransaction',
        'currentClassName' => 'App\\Domain\\Payments\\Models\\BankTransaction',
        'aliasName' => NULL,
      ),
      'account' => 
      array (
        'name' => 'account',
        'parameters' => 
        array (
        ),
        'returnsReference' => false,
        'returnType' => 
        array (
          'class' => 'PHPStan\\BetterReflection\\Reflection\\ReflectionNamedType',
          'data' => 
          array (
            'name' => 'Illuminate\\Database\\Eloquent\\Relations\\BelongsTo',
            'isIdentifier' => false,
          ),
        ),
        'attributes' => 
        array (
        ),
        'docComment' => NULL,
        'startLine' => 38,
        'endLine' => 41,
        'startColumn' => 5,
        'endColumn' => 5,
        'couldThrow' => false,
        'isClosure' => false,
        'isGenerator' => false,
        'isVariadic' => false,
        'modifiers' => 1,
        'namespace' => 'App\\Domain\\Payments\\Models',
        'declaringClassName' => 'App\\Domain\\Payments\\Models\\BankTransaction',
        'implementingClassName' => 'App\\Domain\\Payments\\Models\\BankTransaction',
        'currentClassName' => 'App\\Domain\\Payments\\Models\\BankTransaction',
        'aliasName' => NULL,
      ),
      'warehouse' => 
      array (
        'name' => 'warehouse',
        'parameters' => 
        array (
        ),
        'returnsReference' => false,
        'returnType' => 
        array (
          'class' => 'PHPStan\\BetterReflection\\Reflection\\ReflectionNamedType',
          'data' => 
          array (
            'name' => 'Illuminate\\Database\\Eloquent\\Relations\\BelongsTo',
            'isIdentifier' => false,
          ),
        ),
        'attributes' => 
        array (
        ),
        'docComment' => NULL,
        'startLine' => 43,
        'endLine' => 46,
        'startColumn' => 5,
        'endColumn' => 5,
        'couldThrow' => false,
        'isClosure' => false,
        'isGenerator' => false,
        'isVariadic' => false,
        'modifiers' => 1,
        'namespace' => 'App\\Domain\\Payments\\Models',
        'declaringClassName' => 'App\\Domain\\Payments\\Models\\BankTransaction',
        'implementingClassName' => 'App\\Domain\\Payments\\Models\\BankTransaction',
        'currentClassName' => 'App\\Domain\\Payments\\Models\\BankTransaction',
        'aliasName' => NULL,
      ),
      'creator' => 
      array (
        'name' => 'creator',
        'parameters' => 
        array (
        ),
        'returnsReference' => false,
        'returnType' => 
        array (
          'class' => 'PHPStan\\BetterReflection\\Reflection\\ReflectionNamedType',
          'data' => 
          array (
            'name' => 'Illuminate\\Database\\Eloquent\\Relations\\BelongsTo',
            'isIdentifier' => false,
          ),
        ),
        'attributes' => 
        array (
        ),
        'docComment' => NULL,
        'startLine' => 48,
        'endLine' => 51,
        'startColumn' => 5,
        'endColumn' => 5,
        'couldThrow' => false,
        'isClosure' => false,
        'isGenerator' => false,
        'isVariadic' => false,
        'modifiers' => 1,
        'namespace' => 'App\\Domain\\Payments\\Models',
        'declaringClassName' => 'App\\Domain\\Payments\\Models\\BankTransaction',
        'implementingClassName' => 'App\\Domain\\Payments\\Models\\BankTransaction',
        'currentClassName' => 'App\\Domain\\Payments\\Models\\BankTransaction',
        'aliasName' => NULL,
      ),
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