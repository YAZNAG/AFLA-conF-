<?php declare(strict_types = 1);

// odsl-C:\OPTIZAWORKS\Afla confience\backend\app\Domain\Expenses\Models\RecurringExpense.php-PHPStan\BetterReflection\Reflection\ReflectionClass-App\Domain\Expenses\Models\RecurringExpense
return \PHPStan\Cache\CacheItem::__set_state(array(
   'variableKey' => 'v2-6.70.0.3-8.3.22-5f580d4ed11648473d2a67263fccb1d01df5dc0acef8827a7ab9714161253297',
   'data' => 
  array (
    'locatedSource' => 
    array (
      'class' => 'PHPStan\\BetterReflection\\SourceLocator\\Located\\LocatedSource',
      'data' => 
      array (
        'name' => 'App\\Domain\\Expenses\\Models\\RecurringExpense',
        'filename' => 'C:/OPTIZAWORKS/Afla confience/backend/app/Domain/Expenses/Models/RecurringExpense.php',
      ),
    ),
    'namespace' => 'App\\Domain\\Expenses\\Models',
    'name' => 'App\\Domain\\Expenses\\Models\\RecurringExpense',
    'shortName' => 'RecurringExpense',
    'isInterface' => false,
    'isTrait' => false,
    'isEnum' => false,
    'isBackedEnum' => false,
    'modifiers' => 32,
    'docComment' => '/**
 * Charge fixe : saisie une fois, due chaque mois.
 */',
    'attributes' => 
    array (
    ),
    'startLine' => 18,
    'endLine' => 76,
    'startColumn' => 1,
    'endColumn' => 1,
    'parentClassName' => 'Illuminate\\Database\\Eloquent\\Model',
    'implementsClassNames' => 
    array (
    ),
    'traitClassNames' => 
    array (
      0 => 'Illuminate\\Database\\Eloquent\\Factories\\HasFactory',
    ),
    'immediateConstants' => 
    array (
    ),
    'immediateProperties' => 
    array (
      'fillable' => 
      array (
        'declaringClassName' => 'App\\Domain\\Expenses\\Models\\RecurringExpense',
        'implementingClassName' => 'App\\Domain\\Expenses\\Models\\RecurringExpense',
        'name' => 'fillable',
        'modifiers' => 2,
        'type' => NULL,
        'default' => 
        array (
          'code' => '[\'label\', \'expense_category_id\', \'warehouse_id\', \'amount\', \'day_of_month\', \'start_period\', \'end_period\', \'is_active\', \'notes\', \'created_by\']',
          'attributes' => 
          array (
            'startLine' => 22,
            'endLine' => 33,
            'startTokenPos' => 75,
            'startFilePos' => 539,
            'endTokenPos' => 107,
            'endFilePos' => 765,
          ),
        ),
        'docComment' => NULL,
        'attributes' => 
        array (
        ),
        'startLine' => 22,
        'endLine' => 33,
        'startColumn' => 5,
        'endColumn' => 6,
        'isPromoted' => false,
        'declaredAtCompileTime' => true,
        'immediateVirtual' => false,
        'immediateHooks' => 
        array (
        ),
      ),
      'casts' => 
      array (
        'declaringClassName' => 'App\\Domain\\Expenses\\Models\\RecurringExpense',
        'implementingClassName' => 'App\\Domain\\Expenses\\Models\\RecurringExpense',
        'name' => 'casts',
        'modifiers' => 2,
        'type' => NULL,
        'default' => 
        array (
          'code' => '[\'amount\' => \'decimal:2\', \'day_of_month\' => \'integer\', \'is_active\' => \'boolean\']',
          'attributes' => 
          array (
            'startLine' => 35,
            'endLine' => 39,
            'startTokenPos' => 116,
            'startFilePos' => 792,
            'endTokenPos' => 139,
            'endFilePos' => 902,
          ),
        ),
        'docComment' => NULL,
        'attributes' => 
        array (
        ),
        'startLine' => 35,
        'endLine' => 39,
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
      'booted' => 
      array (
        'name' => 'booted',
        'parameters' => 
        array (
        ),
        'returnsReference' => false,
        'returnType' => 
        array (
          'class' => 'PHPStan\\BetterReflection\\Reflection\\ReflectionNamedType',
          'data' => 
          array (
            'name' => 'void',
            'isIdentifier' => true,
          ),
        ),
        'attributes' => 
        array (
        ),
        'docComment' => NULL,
        'startLine' => 41,
        'endLine' => 47,
        'startColumn' => 5,
        'endColumn' => 5,
        'couldThrow' => false,
        'isClosure' => false,
        'isGenerator' => false,
        'isVariadic' => false,
        'modifiers' => 18,
        'namespace' => 'App\\Domain\\Expenses\\Models',
        'declaringClassName' => 'App\\Domain\\Expenses\\Models\\RecurringExpense',
        'implementingClassName' => 'App\\Domain\\Expenses\\Models\\RecurringExpense',
        'currentClassName' => 'App\\Domain\\Expenses\\Models\\RecurringExpense',
        'aliasName' => NULL,
      ),
      'category' => 
      array (
        'name' => 'category',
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
        'startLine' => 49,
        'endLine' => 52,
        'startColumn' => 5,
        'endColumn' => 5,
        'couldThrow' => false,
        'isClosure' => false,
        'isGenerator' => false,
        'isVariadic' => false,
        'modifiers' => 1,
        'namespace' => 'App\\Domain\\Expenses\\Models',
        'declaringClassName' => 'App\\Domain\\Expenses\\Models\\RecurringExpense',
        'implementingClassName' => 'App\\Domain\\Expenses\\Models\\RecurringExpense',
        'currentClassName' => 'App\\Domain\\Expenses\\Models\\RecurringExpense',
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
        'startLine' => 54,
        'endLine' => 57,
        'startColumn' => 5,
        'endColumn' => 5,
        'couldThrow' => false,
        'isClosure' => false,
        'isGenerator' => false,
        'isVariadic' => false,
        'modifiers' => 1,
        'namespace' => 'App\\Domain\\Expenses\\Models',
        'declaringClassName' => 'App\\Domain\\Expenses\\Models\\RecurringExpense',
        'implementingClassName' => 'App\\Domain\\Expenses\\Models\\RecurringExpense',
        'currentClassName' => 'App\\Domain\\Expenses\\Models\\RecurringExpense',
        'aliasName' => NULL,
      ),
      'occurrences' => 
      array (
        'name' => 'occurrences',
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
        'startLine' => 59,
        'endLine' => 62,
        'startColumn' => 5,
        'endColumn' => 5,
        'couldThrow' => false,
        'isClosure' => false,
        'isGenerator' => false,
        'isVariadic' => false,
        'modifiers' => 1,
        'namespace' => 'App\\Domain\\Expenses\\Models',
        'declaringClassName' => 'App\\Domain\\Expenses\\Models\\RecurringExpense',
        'implementingClassName' => 'App\\Domain\\Expenses\\Models\\RecurringExpense',
        'currentClassName' => 'App\\Domain\\Expenses\\Models\\RecurringExpense',
        'aliasName' => NULL,
      ),
      'dueDateFor' => 
      array (
        'name' => 'dueDateFor',
        'parameters' => 
        array (
          'period' => 
          array (
            'name' => 'period',
            'default' => NULL,
            'type' => 
            array (
              'class' => 'PHPStan\\BetterReflection\\Reflection\\ReflectionNamedType',
              'data' => 
              array (
                'name' => 'string',
                'isIdentifier' => true,
              ),
            ),
            'isVariadic' => false,
            'byRef' => false,
            'isPromoted' => false,
            'attributes' => 
            array (
            ),
            'startLine' => 70,
            'endLine' => 70,
            'startColumn' => 32,
            'endColumn' => 45,
            'parameterIndex' => 0,
            'isOptional' => false,
          ),
        ),
        'returnsReference' => false,
        'returnType' => 
        array (
          'class' => 'PHPStan\\BetterReflection\\Reflection\\ReflectionNamedType',
          'data' => 
          array (
            'name' => 'Illuminate\\Support\\Carbon',
            'isIdentifier' => false,
          ),
        ),
        'attributes' => 
        array (
        ),
        'docComment' => '/**
 * Date d\'échéance du mois donné.
 *
 * Le jour est ramené au dernier jour du mois quand il le dépasse : « le
 * 31 » doit tomber le 28 en février, pas déborder sur mars.
 */',
        'startLine' => 70,
        'endLine' => 75,
        'startColumn' => 5,
        'endColumn' => 5,
        'couldThrow' => false,
        'isClosure' => false,
        'isGenerator' => false,
        'isVariadic' => false,
        'modifiers' => 1,
        'namespace' => 'App\\Domain\\Expenses\\Models',
        'declaringClassName' => 'App\\Domain\\Expenses\\Models\\RecurringExpense',
        'implementingClassName' => 'App\\Domain\\Expenses\\Models\\RecurringExpense',
        'currentClassName' => 'App\\Domain\\Expenses\\Models\\RecurringExpense',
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