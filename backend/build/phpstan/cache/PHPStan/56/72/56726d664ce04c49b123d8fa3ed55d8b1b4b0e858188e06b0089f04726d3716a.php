<?php declare(strict_types = 1);

// odsl-C:\OPTIZAWORKS\Afla confience\backend\app\Support\Scopes\WarehouseScope.php-PHPStan\BetterReflection\Reflection\ReflectionClass-App\Support\Scopes\WarehouseScope
return \PHPStan\Cache\CacheItem::__set_state(array(
   'variableKey' => 'v2-6.70.0.3-8.3.22-086152751d785909aa93a582a599f8dae5e197fe384795440144deff5cc66782',
   'data' => 
  array (
    'locatedSource' => 
    array (
      'class' => 'PHPStan\\BetterReflection\\SourceLocator\\Located\\LocatedSource',
      'data' => 
      array (
        'name' => 'App\\Support\\Scopes\\WarehouseScope',
        'filename' => 'C:/OPTIZAWORKS/Afla confience/backend/app/Support/Scopes/WarehouseScope.php',
      ),
    ),
    'namespace' => 'App\\Support\\Scopes',
    'name' => 'App\\Support\\Scopes\\WarehouseScope',
    'shortName' => 'WarehouseScope',
    'isInterface' => false,
    'isTrait' => false,
    'isEnum' => false,
    'isBackedEnum' => false,
    'modifiers' => 32,
    'docComment' => '/**
 * Filtre automatiquement tout modèle rattaché à un lieu selon le lieu de
 * l\'utilisateur connecté. Le filtre repose sur une PERMISSION, jamais sur un
 * nom de rôle, et ne dépend jamais d\'un paramètre client.
 */',
    'attributes' => 
    array (
    ),
    'startLine' => 16,
    'endLine' => 62,
    'startColumn' => 1,
    'endColumn' => 1,
    'parentClassName' => NULL,
    'implementsClassNames' => 
    array (
      0 => 'Illuminate\\Database\\Eloquent\\Scope',
    ),
    'traitClassNames' => 
    array (
    ),
    'immediateConstants' => 
    array (
      'DEFAULT_GLOBAL_PERMISSION' => 
      array (
        'declaringClassName' => 'App\\Support\\Scopes\\WarehouseScope',
        'implementingClassName' => 'App\\Support\\Scopes\\WarehouseScope',
        'name' => 'DEFAULT_GLOBAL_PERMISSION',
        'modifiers' => 1,
        'type' => NULL,
        'value' => 
        array (
          'code' => '\'stock.view_global\'',
          'attributes' => 
          array (
            'startLine' => 18,
            'endLine' => 18,
            'startTokenPos' => 52,
            'startFilePos' => 504,
            'endTokenPos' => 52,
            'endFilePos' => 522,
          ),
        ),
        'docComment' => NULL,
        'attributes' => 
        array (
        ),
        'startLine' => 18,
        'endLine' => 18,
        'startColumn' => 5,
        'endColumn' => 65,
      ),
    ),
    'immediateProperties' => 
    array (
      'includeNull' => 
      array (
        'declaringClassName' => 'App\\Support\\Scopes\\WarehouseScope',
        'implementingClassName' => 'App\\Support\\Scopes\\WarehouseScope',
        'name' => 'includeNull',
        'modifiers' => 132,
        'type' => 
        array (
          'class' => 'PHPStan\\BetterReflection\\Reflection\\ReflectionNamedType',
          'data' => 
          array (
            'name' => 'bool',
            'isIdentifier' => true,
          ),
        ),
        'default' => 
        array (
          'code' => 'false',
          'attributes' => 
          array (
            'startLine' => 26,
            'endLine' => 26,
            'startTokenPos' => 73,
            'startFilePos' => 930,
            'endTokenPos' => 73,
            'endFilePos' => 934,
          ),
        ),
        'docComment' => NULL,
        'attributes' => 
        array (
        ),
        'startLine' => 26,
        'endLine' => 26,
        'startColumn' => 33,
        'endColumn' => 74,
        'isPromoted' => true,
        'declaredAtCompileTime' => true,
        'immediateVirtual' => false,
        'immediateHooks' => 
        array (
        ),
      ),
    ),
    'immediateMethods' => 
    array (
      '__construct' => 
      array (
        'name' => '__construct',
        'parameters' => 
        array (
          'includeNull' => 
          array (
            'name' => 'includeNull',
            'default' => 
            array (
              'code' => 'false',
              'attributes' => 
              array (
                'startLine' => 26,
                'endLine' => 26,
                'startTokenPos' => 73,
                'startFilePos' => 930,
                'endTokenPos' => 73,
                'endFilePos' => 934,
              ),
            ),
            'type' => 
            array (
              'class' => 'PHPStan\\BetterReflection\\Reflection\\ReflectionNamedType',
              'data' => 
              array (
                'name' => 'bool',
                'isIdentifier' => true,
              ),
            ),
            'isVariadic' => false,
            'byRef' => false,
            'isPromoted' => true,
            'attributes' => 
            array (
            ),
            'startLine' => 26,
            'endLine' => 26,
            'startColumn' => 33,
            'endColumn' => 74,
            'parameterIndex' => 0,
            'isOptional' => true,
          ),
        ),
        'returnsReference' => false,
        'returnType' => NULL,
        'attributes' => 
        array (
        ),
        'docComment' => '/**
 * @param  bool  $includeNull  Conserve aussi les lignes sans lieu. Utile
 *                             pour ce qui relève de la société entière —
 *                             une charge fixe non imputée à un lieu doit
 *                             rester visible de tous, pas disparaître.
 */',
        'startLine' => 26,
        'endLine' => 26,
        'startColumn' => 5,
        'endColumn' => 78,
        'couldThrow' => false,
        'isClosure' => false,
        'isGenerator' => false,
        'isVariadic' => false,
        'modifiers' => 1,
        'namespace' => 'App\\Support\\Scopes',
        'declaringClassName' => 'App\\Support\\Scopes\\WarehouseScope',
        'implementingClassName' => 'App\\Support\\Scopes\\WarehouseScope',
        'currentClassName' => 'App\\Support\\Scopes\\WarehouseScope',
        'aliasName' => NULL,
      ),
      'apply' => 
      array (
        'name' => 'apply',
        'parameters' => 
        array (
          'builder' => 
          array (
            'name' => 'builder',
            'default' => NULL,
            'type' => 
            array (
              'class' => 'PHPStan\\BetterReflection\\Reflection\\ReflectionNamedType',
              'data' => 
              array (
                'name' => 'Illuminate\\Database\\Eloquent\\Builder',
                'isIdentifier' => false,
              ),
            ),
            'isVariadic' => false,
            'byRef' => false,
            'isPromoted' => false,
            'attributes' => 
            array (
            ),
            'startLine' => 31,
            'endLine' => 31,
            'startColumn' => 27,
            'endColumn' => 42,
            'parameterIndex' => 0,
            'isOptional' => false,
          ),
          'model' => 
          array (
            'name' => 'model',
            'default' => NULL,
            'type' => 
            array (
              'class' => 'PHPStan\\BetterReflection\\Reflection\\ReflectionNamedType',
              'data' => 
              array (
                'name' => 'Illuminate\\Database\\Eloquent\\Model',
                'isIdentifier' => false,
              ),
            ),
            'isVariadic' => false,
            'byRef' => false,
            'isPromoted' => false,
            'attributes' => 
            array (
            ),
            'startLine' => 31,
            'endLine' => 31,
            'startColumn' => 45,
            'endColumn' => 56,
            'parameterIndex' => 1,
            'isOptional' => false,
          ),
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
 * @param  Builder<Model>  $builder
 */',
        'startLine' => 31,
        'endLine' => 61,
        'startColumn' => 5,
        'endColumn' => 5,
        'couldThrow' => false,
        'isClosure' => false,
        'isGenerator' => false,
        'isVariadic' => false,
        'modifiers' => 1,
        'namespace' => 'App\\Support\\Scopes',
        'declaringClassName' => 'App\\Support\\Scopes\\WarehouseScope',
        'implementingClassName' => 'App\\Support\\Scopes\\WarehouseScope',
        'currentClassName' => 'App\\Support\\Scopes\\WarehouseScope',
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