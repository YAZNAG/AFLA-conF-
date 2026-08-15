<?php declare(strict_types = 1);

// odsl-C:\OPTIZAWORKS\Afla confience\backend\app\Domain\Payments\Models\BankAccount.php-PHPStan\BetterReflection\Reflection\ReflectionClass-App\Domain\Payments\Models\BankAccount
return \PHPStan\Cache\CacheItem::__set_state(array(
   'variableKey' => 'v2-6.70.0.3-8.3.22-e6d1690ae5d003ef54f7b3321a0717ca68ec03983a19c37d5c9483784b952dc4',
   'data' => 
  array (
    'locatedSource' => 
    array (
      'class' => 'PHPStan\\BetterReflection\\SourceLocator\\Located\\LocatedSource',
      'data' => 
      array (
        'name' => 'App\\Domain\\Payments\\Models\\BankAccount',
        'filename' => 'C:/OPTIZAWORKS/Afla confience/backend/app/Domain/Payments/Models/BankAccount.php',
      ),
    ),
    'namespace' => 'App\\Domain\\Payments\\Models',
    'name' => 'App\\Domain\\Payments\\Models\\BankAccount',
    'shortName' => 'BankAccount',
    'isInterface' => false,
    'isTrait' => false,
    'isEnum' => false,
    'isBackedEnum' => false,
    'modifiers' => 32,
    'docComment' => NULL,
    'attributes' => 
    array (
    ),
    'startLine' => 10,
    'endLine' => 44,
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
    ),
    'immediateProperties' => 
    array (
      'fillable' => 
      array (
        'declaringClassName' => 'App\\Domain\\Payments\\Models\\BankAccount',
        'implementingClassName' => 'App\\Domain\\Payments\\Models\\BankAccount',
        'name' => 'fillable',
        'modifiers' => 2,
        'type' => NULL,
        'default' => 
        array (
          'code' => '[\'name\', \'bank\', \'account_number\', \'opening_balance\', \'is_active\']',
          'attributes' => 
          array (
            'startLine' => 12,
            'endLine' => 18,
            'startTokenPos' => 43,
            'startFilePos' => 231,
            'endTokenPos' => 60,
            'endFilePos' => 343,
          ),
        ),
        'docComment' => NULL,
        'attributes' => 
        array (
        ),
        'startLine' => 12,
        'endLine' => 18,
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
        'startLine' => 20,
        'endLine' => 26,
        'startColumn' => 5,
        'endColumn' => 5,
        'couldThrow' => false,
        'isClosure' => false,
        'isGenerator' => false,
        'isVariadic' => false,
        'modifiers' => 2,
        'namespace' => 'App\\Domain\\Payments\\Models',
        'declaringClassName' => 'App\\Domain\\Payments\\Models\\BankAccount',
        'implementingClassName' => 'App\\Domain\\Payments\\Models\\BankAccount',
        'currentClassName' => 'App\\Domain\\Payments\\Models\\BankAccount',
        'aliasName' => NULL,
      ),
      'transactions' => 
      array (
        'name' => 'transactions',
        'parameters' => 
        array (
        ),
        'returnsReference' => false,
        'returnType' => 
        array (
          'class' => 'PHPStan\\BetterReflection\\Reflection\\ReflectionNamedType',
          'data' => 
          array (
            'name' => 'Illuminate\\Database\\Eloquent\\Relations\\HasMany',
            'isIdentifier' => false,
          ),
        ),
        'attributes' => 
        array (
        ),
        'docComment' => NULL,
        'startLine' => 28,
        'endLine' => 31,
        'startColumn' => 5,
        'endColumn' => 5,
        'couldThrow' => false,
        'isClosure' => false,
        'isGenerator' => false,
        'isVariadic' => false,
        'modifiers' => 1,
        'namespace' => 'App\\Domain\\Payments\\Models',
        'declaringClassName' => 'App\\Domain\\Payments\\Models\\BankAccount',
        'implementingClassName' => 'App\\Domain\\Payments\\Models\\BankAccount',
        'currentClassName' => 'App\\Domain\\Payments\\Models\\BankAccount',
        'aliasName' => NULL,
      ),
      'balance' => 
      array (
        'name' => 'balance',
        'parameters' => 
        array (
        ),
        'returnsReference' => false,
        'returnType' => 
        array (
          'class' => 'PHPStan\\BetterReflection\\Reflection\\ReflectionNamedType',
          'data' => 
          array (
            'name' => 'float',
            'isIdentifier' => true,
          ),
        ),
        'attributes' => 
        array (
        ),
        'docComment' => '/**
 * Solde courant = solde d\'ouverture + crédits − débits.
 * Calculé en SQL : la liste des mouvements peut être longue.
 */',
        'startLine' => 37,
        'endLine' => 43,
        'startColumn' => 5,
        'endColumn' => 5,
        'couldThrow' => false,
        'isClosure' => false,
        'isGenerator' => false,
        'isVariadic' => false,
        'modifiers' => 1,
        'namespace' => 'App\\Domain\\Payments\\Models',
        'declaringClassName' => 'App\\Domain\\Payments\\Models\\BankAccount',
        'implementingClassName' => 'App\\Domain\\Payments\\Models\\BankAccount',
        'currentClassName' => 'App\\Domain\\Payments\\Models\\BankAccount',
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