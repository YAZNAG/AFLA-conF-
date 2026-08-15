<?php declare(strict_types = 1);

// odsl-C:\OPTIZAWORKS\Afla confience\backend\app\Domain\Expenses\Models\Expense.php-PHPStan\BetterReflection\Reflection\ReflectionClass-App\Domain\Expenses\Models\Expense
return \PHPStan\Cache\CacheItem::__set_state(array(
   'variableKey' => 'v2-6.70.0.3-8.3.22-197a2a02272b9da37f8f161fb3a843218c12a6349172b2525824fe6fb67f3a48',
   'data' => 
  array (
    'locatedSource' => 
    array (
      'class' => 'PHPStan\\BetterReflection\\SourceLocator\\Located\\LocatedSource',
      'data' => 
      array (
        'name' => 'App\\Domain\\Expenses\\Models\\Expense',
        'filename' => 'C:/OPTIZAWORKS/Afla confience/backend/app/Domain/Expenses/Models/Expense.php',
      ),
    ),
    'namespace' => 'App\\Domain\\Expenses\\Models',
    'name' => 'App\\Domain\\Expenses\\Models\\Expense',
    'shortName' => 'Expense',
    'isInterface' => false,
    'isTrait' => false,
    'isEnum' => false,
    'isBackedEnum' => false,
    'modifiers' => 32,
    'docComment' => '/**
 * Charge (dépense) par lieu et par utilisateur, validée par le responsable.
 *
 * @property int $id
 * @property int $expense_category_id
 * @property int|null $warehouse_id
 * @property int $user_id
 * @property string $label
 * @property string $amount
 * @property Carbon $expense_date
 * @property string|null $receipt_path
 * @property string $status
 * @property int|null $approved_by
 */',
    'attributes' => 
    array (
    ),
    'startLine' => 28,
    'endLine' => 97,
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
      'STATUS_PENDING' => 
      array (
        'declaringClassName' => 'App\\Domain\\Expenses\\Models\\Expense',
        'implementingClassName' => 'App\\Domain\\Expenses\\Models\\Expense',
        'name' => 'STATUS_PENDING',
        'modifiers' => 1,
        'type' => NULL,
        'value' => 
        array (
          'code' => '\'pending\'',
          'attributes' => 
          array (
            'startLine' => 30,
            'endLine' => 30,
            'startTokenPos' => 67,
            'startFilePos' => 774,
            'endTokenPos' => 67,
            'endFilePos' => 782,
          ),
        ),
        'docComment' => NULL,
        'attributes' => 
        array (
        ),
        'startLine' => 30,
        'endLine' => 30,
        'startColumn' => 5,
        'endColumn' => 44,
      ),
      'STATUS_APPROVED' => 
      array (
        'declaringClassName' => 'App\\Domain\\Expenses\\Models\\Expense',
        'implementingClassName' => 'App\\Domain\\Expenses\\Models\\Expense',
        'name' => 'STATUS_APPROVED',
        'modifiers' => 1,
        'type' => NULL,
        'value' => 
        array (
          'code' => '\'approved\'',
          'attributes' => 
          array (
            'startLine' => 32,
            'endLine' => 32,
            'startTokenPos' => 78,
            'startFilePos' => 821,
            'endTokenPos' => 78,
            'endFilePos' => 830,
          ),
        ),
        'docComment' => NULL,
        'attributes' => 
        array (
        ),
        'startLine' => 32,
        'endLine' => 32,
        'startColumn' => 5,
        'endColumn' => 46,
      ),
      'STATUS_REJECTED' => 
      array (
        'declaringClassName' => 'App\\Domain\\Expenses\\Models\\Expense',
        'implementingClassName' => 'App\\Domain\\Expenses\\Models\\Expense',
        'name' => 'STATUS_REJECTED',
        'modifiers' => 1,
        'type' => NULL,
        'value' => 
        array (
          'code' => '\'rejected\'',
          'attributes' => 
          array (
            'startLine' => 34,
            'endLine' => 34,
            'startTokenPos' => 89,
            'startFilePos' => 869,
            'endTokenPos' => 89,
            'endFilePos' => 878,
          ),
        ),
        'docComment' => NULL,
        'attributes' => 
        array (
        ),
        'startLine' => 34,
        'endLine' => 34,
        'startColumn' => 5,
        'endColumn' => 46,
      ),
    ),
    'immediateProperties' => 
    array (
      'fillable' => 
      array (
        'declaringClassName' => 'App\\Domain\\Expenses\\Models\\Expense',
        'implementingClassName' => 'App\\Domain\\Expenses\\Models\\Expense',
        'name' => 'fillable',
        'modifiers' => 2,
        'type' => NULL,
        'default' => 
        array (
          'code' => '[\'expense_category_id\', \'warehouse_id\', \'user_id\', \'label\', \'amount\', \'payment_method_id\', \'expense_date\', \'receipt_path\', \'status\', \'approved_by\']',
          'attributes' => 
          array (
            'startLine' => 36,
            'endLine' => 47,
            'startTokenPos' => 98,
            'startFilePos' => 908,
            'endTokenPos' => 130,
            'endFilePos' => 1141,
          ),
        ),
        'docComment' => NULL,
        'attributes' => 
        array (
        ),
        'startLine' => 36,
        'endLine' => 47,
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
        'docComment' => '/**
 * Cloisonnement par lieu : sans la permission « stock.view_global »,
 * un utilisateur ne voit que la charge de son propre lieu.
 */',
        'startLine' => 53,
        'endLine' => 56,
        'startColumn' => 5,
        'endColumn' => 5,
        'couldThrow' => false,
        'isClosure' => false,
        'isGenerator' => false,
        'isVariadic' => false,
        'modifiers' => 18,
        'namespace' => 'App\\Domain\\Expenses\\Models',
        'declaringClassName' => 'App\\Domain\\Expenses\\Models\\Expense',
        'implementingClassName' => 'App\\Domain\\Expenses\\Models\\Expense',
        'currentClassName' => 'App\\Domain\\Expenses\\Models\\Expense',
        'aliasName' => NULL,
      ),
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
        'docComment' => '/**
 * @return array<string, string>
 */',
        'startLine' => 61,
        'endLine' => 67,
        'startColumn' => 5,
        'endColumn' => 5,
        'couldThrow' => false,
        'isClosure' => false,
        'isGenerator' => false,
        'isVariadic' => false,
        'modifiers' => 2,
        'namespace' => 'App\\Domain\\Expenses\\Models',
        'declaringClassName' => 'App\\Domain\\Expenses\\Models\\Expense',
        'implementingClassName' => 'App\\Domain\\Expenses\\Models\\Expense',
        'currentClassName' => 'App\\Domain\\Expenses\\Models\\Expense',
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
        'docComment' => '/**
 * @return BelongsTo<ExpenseCategory, $this>
 */',
        'startLine' => 72,
        'endLine' => 75,
        'startColumn' => 5,
        'endColumn' => 5,
        'couldThrow' => false,
        'isClosure' => false,
        'isGenerator' => false,
        'isVariadic' => false,
        'modifiers' => 1,
        'namespace' => 'App\\Domain\\Expenses\\Models',
        'declaringClassName' => 'App\\Domain\\Expenses\\Models\\Expense',
        'implementingClassName' => 'App\\Domain\\Expenses\\Models\\Expense',
        'currentClassName' => 'App\\Domain\\Expenses\\Models\\Expense',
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
        'startLine' => 77,
        'endLine' => 80,
        'startColumn' => 5,
        'endColumn' => 5,
        'couldThrow' => false,
        'isClosure' => false,
        'isGenerator' => false,
        'isVariadic' => false,
        'modifiers' => 1,
        'namespace' => 'App\\Domain\\Expenses\\Models',
        'declaringClassName' => 'App\\Domain\\Expenses\\Models\\Expense',
        'implementingClassName' => 'App\\Domain\\Expenses\\Models\\Expense',
        'currentClassName' => 'App\\Domain\\Expenses\\Models\\Expense',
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
        'docComment' => '/**
 * @return BelongsTo<Warehouse, $this>
 */',
        'startLine' => 85,
        'endLine' => 88,
        'startColumn' => 5,
        'endColumn' => 5,
        'couldThrow' => false,
        'isClosure' => false,
        'isGenerator' => false,
        'isVariadic' => false,
        'modifiers' => 1,
        'namespace' => 'App\\Domain\\Expenses\\Models',
        'declaringClassName' => 'App\\Domain\\Expenses\\Models\\Expense',
        'implementingClassName' => 'App\\Domain\\Expenses\\Models\\Expense',
        'currentClassName' => 'App\\Domain\\Expenses\\Models\\Expense',
        'aliasName' => NULL,
      ),
      'user' => 
      array (
        'name' => 'user',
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
        'docComment' => '/**
 * @return BelongsTo<User, $this>
 */',
        'startLine' => 93,
        'endLine' => 96,
        'startColumn' => 5,
        'endColumn' => 5,
        'couldThrow' => false,
        'isClosure' => false,
        'isGenerator' => false,
        'isVariadic' => false,
        'modifiers' => 1,
        'namespace' => 'App\\Domain\\Expenses\\Models',
        'declaringClassName' => 'App\\Domain\\Expenses\\Models\\Expense',
        'implementingClassName' => 'App\\Domain\\Expenses\\Models\\Expense',
        'currentClassName' => 'App\\Domain\\Expenses\\Models\\Expense',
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