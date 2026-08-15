<?php declare(strict_types = 1);

// osfsl-C:\OPTIZAWORKS\Afla confience\backend\app\Domain\Payments\Models\BankAccount.php-PHPStan\BetterReflection\Reflection\ReflectionClass-App\Domain\Payments\Models\BankAccount
return \PHPStan\Cache\CacheItem::__set_state(array(
   'variableKey' => 'v2-6f4389732446951d6ce26871f094cbc3319ccc0000ed3918bd89e879033df21c-8.3.22-6.70.0.3',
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
    'endLine' => 45,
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
            'startFilePos' => 242,
            'endTokenPos' => 60,
            'endFilePos' => 360,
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
        'docComment' => '/** @return HasMany<BankTransaction, $this> */',
        'startLine' => 29,
        'endLine' => 32,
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
        'startLine' => 38,
        'endLine' => 44,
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