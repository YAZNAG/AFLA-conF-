<?php declare(strict_types = 1);

// odsl-C:\OPTIZAWORKS\Afla confience\backend\app\Domain\Expenses\Models\RecurringExpenseOccurrence.php-PHPStan\BetterReflection\Reflection\ReflectionClass-App\Domain\Expenses\Models\RecurringExpenseOccurrence
return \PHPStan\Cache\CacheItem::__set_state(array(
   'variableKey' => 'v2-6.70.0.3-8.3.22-f01a00608bd2e857fb4d73de86fe082b2140a3487625dbb56827512e354cc75c',
   'data' => 
  array (
    'locatedSource' => 
    array (
      'class' => 'PHPStan\\BetterReflection\\SourceLocator\\Located\\LocatedSource',
      'data' => 
      array (
        'name' => 'App\\Domain\\Expenses\\Models\\RecurringExpenseOccurrence',
        'filename' => 'C:/OPTIZAWORKS/Afla confience/backend/app/Domain/Expenses/Models/RecurringExpenseOccurrence.php',
      ),
    ),
    'namespace' => 'App\\Domain\\Expenses\\Models',
    'name' => 'App\\Domain\\Expenses\\Models\\RecurringExpenseOccurrence',
    'shortName' => 'RecurringExpenseOccurrence',
    'isInterface' => false,
    'isTrait' => false,
    'isEnum' => false,
    'isBackedEnum' => false,
    'modifiers' => 32,
    'docComment' => '/**
 * Échéance mensuelle d\'une charge fixe.
 */',
    'attributes' => 
    array (
    ),
    'startLine' => 15,
    'endLine' => 64,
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
      'STATUS_PENDING' => 
      array (
        'declaringClassName' => 'App\\Domain\\Expenses\\Models\\RecurringExpenseOccurrence',
        'implementingClassName' => 'App\\Domain\\Expenses\\Models\\RecurringExpenseOccurrence',
        'name' => 'STATUS_PENDING',
        'modifiers' => 1,
        'type' => NULL,
        'value' => 
        array (
          'code' => '\'pending\'',
          'attributes' => 
          array (
            'startLine' => 19,
            'endLine' => 19,
            'startTokenPos' => 62,
            'startFilePos' => 429,
            'endTokenPos' => 62,
            'endFilePos' => 437,
          ),
        ),
        'docComment' => NULL,
        'attributes' => 
        array (
        ),
        'startLine' => 19,
        'endLine' => 19,
        'startColumn' => 5,
        'endColumn' => 44,
      ),
      'STATUS_PAID' => 
      array (
        'declaringClassName' => 'App\\Domain\\Expenses\\Models\\RecurringExpenseOccurrence',
        'implementingClassName' => 'App\\Domain\\Expenses\\Models\\RecurringExpenseOccurrence',
        'name' => 'STATUS_PAID',
        'modifiers' => 1,
        'type' => NULL,
        'value' => 
        array (
          'code' => '\'paid\'',
          'attributes' => 
          array (
            'startLine' => 20,
            'endLine' => 20,
            'startTokenPos' => 73,
            'startFilePos' => 471,
            'endTokenPos' => 73,
            'endFilePos' => 476,
          ),
        ),
        'docComment' => NULL,
        'attributes' => 
        array (
        ),
        'startLine' => 20,
        'endLine' => 20,
        'startColumn' => 5,
        'endColumn' => 38,
      ),
      'STATUS_SKIPPED' => 
      array (
        'declaringClassName' => 'App\\Domain\\Expenses\\Models\\RecurringExpenseOccurrence',
        'implementingClassName' => 'App\\Domain\\Expenses\\Models\\RecurringExpenseOccurrence',
        'name' => 'STATUS_SKIPPED',
        'modifiers' => 1,
        'type' => NULL,
        'value' => 
        array (
          'code' => '\'skipped\'',
          'attributes' => 
          array (
            'startLine' => 21,
            'endLine' => 21,
            'startTokenPos' => 84,
            'startFilePos' => 513,
            'endTokenPos' => 84,
            'endFilePos' => 521,
          ),
        ),
        'docComment' => NULL,
        'attributes' => 
        array (
        ),
        'startLine' => 21,
        'endLine' => 21,
        'startColumn' => 5,
        'endColumn' => 44,
      ),
    ),
    'immediateProperties' => 
    array (
      'fillable' => 
      array (
        'declaringClassName' => 'App\\Domain\\Expenses\\Models\\RecurringExpenseOccurrence',
        'implementingClassName' => 'App\\Domain\\Expenses\\Models\\RecurringExpenseOccurrence',
        'name' => 'fillable',
        'modifiers' => 2,
        'type' => NULL,
        'default' => 
        array (
          'code' => '[\'recurring_expense_id\', \'period\', \'due_date\', \'amount\', \'status\', \'paid_at\', \'payment_method_id\', \'expense_id\', \'paid_by\', \'note\']',
          'attributes' => 
          array (
            'startLine' => 23,
            'endLine' => 34,
            'startTokenPos' => 93,
            'startFilePos' => 551,
            'endTokenPos' => 125,
            'endFilePos' => 768,
          ),
        ),
        'docComment' => NULL,
        'attributes' => 
        array (
        ),
        'startLine' => 23,
        'endLine' => 34,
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
        'declaringClassName' => 'App\\Domain\\Expenses\\Models\\RecurringExpenseOccurrence',
        'implementingClassName' => 'App\\Domain\\Expenses\\Models\\RecurringExpenseOccurrence',
        'name' => 'casts',
        'modifiers' => 2,
        'type' => NULL,
        'default' => 
        array (
          'code' => '[\'due_date\' => \'date\', \'paid_at\' => \'date\', \'amount\' => \'decimal:2\']',
          'attributes' => 
          array (
            'startLine' => 36,
            'endLine' => 40,
            'startTokenPos' => 134,
            'startFilePos' => 795,
            'endTokenPos' => 157,
            'endFilePos' => 893,
          ),
        ),
        'docComment' => NULL,
        'attributes' => 
        array (
        ),
        'startLine' => 36,
        'endLine' => 40,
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
      'recurringExpense' => 
      array (
        'name' => 'recurringExpense',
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
        'startLine' => 42,
        'endLine' => 45,
        'startColumn' => 5,
        'endColumn' => 5,
        'couldThrow' => false,
        'isClosure' => false,
        'isGenerator' => false,
        'isVariadic' => false,
        'modifiers' => 1,
        'namespace' => 'App\\Domain\\Expenses\\Models',
        'declaringClassName' => 'App\\Domain\\Expenses\\Models\\RecurringExpenseOccurrence',
        'implementingClassName' => 'App\\Domain\\Expenses\\Models\\RecurringExpenseOccurrence',
        'currentClassName' => 'App\\Domain\\Expenses\\Models\\RecurringExpenseOccurrence',
        'aliasName' => NULL,
      ),
      'paymentMethod' => 
      array (
        'name' => 'paymentMethod',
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
        'startLine' => 47,
        'endLine' => 50,
        'startColumn' => 5,
        'endColumn' => 5,
        'couldThrow' => false,
        'isClosure' => false,
        'isGenerator' => false,
        'isVariadic' => false,
        'modifiers' => 1,
        'namespace' => 'App\\Domain\\Expenses\\Models',
        'declaringClassName' => 'App\\Domain\\Expenses\\Models\\RecurringExpenseOccurrence',
        'implementingClassName' => 'App\\Domain\\Expenses\\Models\\RecurringExpenseOccurrence',
        'currentClassName' => 'App\\Domain\\Expenses\\Models\\RecurringExpenseOccurrence',
        'aliasName' => NULL,
      ),
      'expense' => 
      array (
        'name' => 'expense',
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
        'startLine' => 52,
        'endLine' => 55,
        'startColumn' => 5,
        'endColumn' => 5,
        'couldThrow' => false,
        'isClosure' => false,
        'isGenerator' => false,
        'isVariadic' => false,
        'modifiers' => 1,
        'namespace' => 'App\\Domain\\Expenses\\Models',
        'declaringClassName' => 'App\\Domain\\Expenses\\Models\\RecurringExpenseOccurrence',
        'implementingClassName' => 'App\\Domain\\Expenses\\Models\\RecurringExpenseOccurrence',
        'currentClassName' => 'App\\Domain\\Expenses\\Models\\RecurringExpenseOccurrence',
        'aliasName' => NULL,
      ),
      'estEnRetard' => 
      array (
        'name' => 'estEnRetard',
        'parameters' => 
        array (
        ),
        'returnsReference' => false,
        'returnType' => 
        array (
          'class' => 'PHPStan\\BetterReflection\\Reflection\\ReflectionNamedType',
          'data' => 
          array (
            'name' => 'bool',
            'isIdentifier' => true,
          ),
        ),
        'attributes' => 
        array (
        ),
        'docComment' => '/** Une échéance échue et non réglée doit rester signalée. */',
        'startLine' => 58,
        'endLine' => 63,
        'startColumn' => 5,
        'endColumn' => 5,
        'couldThrow' => false,
        'isClosure' => false,
        'isGenerator' => false,
        'isVariadic' => false,
        'modifiers' => 1,
        'namespace' => 'App\\Domain\\Expenses\\Models',
        'declaringClassName' => 'App\\Domain\\Expenses\\Models\\RecurringExpenseOccurrence',
        'implementingClassName' => 'App\\Domain\\Expenses\\Models\\RecurringExpenseOccurrence',
        'currentClassName' => 'App\\Domain\\Expenses\\Models\\RecurringExpenseOccurrence',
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