## Release Notes

### v2.0.6 (2019-04-16)

- Upgrade various dependencies to fix security vulnerabilities _(Issue #188)_

### v2.0.5 (2018-10-04)

- Lock `json-schema-faker` to `0.5.0-rc15` to avoid breaking changes _(Issue #188)_

### v2.0.4 (2018-08-31)

- Another attempt at fixing the TypeScript definitions

### v2.0.3 (2018-08-26)

- Fix TypeScript definitions

### v2.0.2 (2018-08-08)

- Fix TypeScript definitions

### v2.0.1 (2018-08-04)

- Fix bug where non-plain objects passed to `Operation#validateRequest`, `Operation#validateResponse`,
  `Parameter#getValue` and `Response#validateResponse` failed input validation _(Issue #35)_
- Upgrade `path-laoder` _(via `json-refs`)_ to upgrade `superagent` to avoid NSP warnings _(Issue #155)_

### v2.0.0 (2018-07-18)

- Added support for performing custom request/response validation by passing in an `options` object as the optional
  second parameter to `Operation#validateRequest`, `Operation#validateResponse` and `Response#validateResponse` with a
  `customValidators` property containing an `Array` of `Function` objects _(Issue #171)_
    - The previously-mentioned APIs were updated to move the optional `strictMode` argument to be a property within the
      `options` object. _(Please review the API documentation for more details.)_
- Added support for registering custom format generators via `options.customFormatGenerators` when creating the
  `SwaggerApi` object and/or calling `SwaggerApi#registerFormatGenerator` _(Issue #100)_
- Added support for registering custom format validators via `options.customFormats` when creating the `SwaggerApi`
  object and/or calling `SwaggerApi#registerFormat` _(Issue #74)_
- Added support for strict request/response validation _(Issue #94)_
    - ~~`Operation#validateRequest`, `Operation#validateResponse` and `Response#validateResponse` now have an optional
    second argument _(`strictMode`)_ that dictates whether strict mode validation is on/off and to what portion(s) of
    the request/response needs to be validated _(`formData` is request only, `headers` are request and response and
    `query` is request only.  Please review the API documentation for more details.)_~~
- Added support for unregistering custom formats and custom format generators by calling `SwaggerApi#unregisterFormat`
  and `SwaggerApi#unregisterFormatGenerator` respectively
- Fix bug where array values in query parameters contained a single item, it could be coerced inadvertently
- Fix bug where default values for arrays were not used when they should be _(Issue #132)_
- Fix bug where global security definitions never made it to its `Operation` object _(Issue #120)_
- Fix bug where missing optional file parameters were treated as a validation failure _(Issue #129)_
- Fix bug where path matching was not case sensitive _(Issue #147)_
- Fix bug where referenceable objects were were remote documents and references to them were not recorded and resulted
  in `UNUSED_DEFINITION` warnings _(Issue #179)_
- Fix bug where references were resolved multiple times _(Issue #123)_
- Fix bug where request validation only worked for `POST` and `PUT` operations _(Issue #134)_
- Fix bug where resolving `consumes`/`produces` was failing _(Issue #92)_
- Fix bug where sample generation for `format: date` failed _(Issue #99, PR #174)_
- Fix bug where `Parameter#getSample` and `Response#getSample` for `type: file` failed _(Issue #159)_
- Fix bug where `Path#getOperation` by `operationId` returned the matching `Path` instead of `Operation` _(Issue #175)_
- Performance improvement by lazily initializing `json-schema-faker` _(PR #153)_
- Updated dependencies _(Issue #62, #72, #80, #84, #104, #141)_
- Update `Operation#validateRequest`, `Operation#validateResponse` and `Response#validateResponse` to no longer validate
  `Content-Type` headers when there is no body _(Issue #164)_
- Updated `ParameterValue` to provide better errors for empty values when `allowEmptyValue` is `false` _(Issue #88)_
- Updated `Sway#getPath` and `Parameter#getValue` to work with request objects containing `originalUrl` _(Issue #156)_
- Updated `Sway#getPath` to better handle multiple matches for `http.ClientRequest` _(or similar)_ _(Issue #76)_
- Updated `Sway#getPath` to work with characters special to
  `RegExp`/[path-to-regexp](https://github.com/pillarjs/path-to-regexp) in path definitions for `http.ClientRequest`
  _(or similar)_ _(Issue #79)_
- Updated `Sway#getOperation` and `Path#getOperation` to work with an `operationId` _(Issue #152)_

### v1.0.0 (2016-04-04)

- Added support for nested query parameters, as supported by [qs](https://github.com/ljharb/qs) _(Issue #39)_
- Added `Operation#getParameter(name, [location])` _(Issue #56)_
- Added `Operation#getSecurity` to gather the _composite security_ for an operation _(The previous approach was to
overwrite `Operation.security` with the computed value but this could be confusing)_
- Added `SwaggerApi.definitionRemotesResolved` _(Object containing the Swagger document with all of its remote
references resolved)_
- Changed object exported in the browser from `SwaggerApi` to `Sway`
- Changed the `definition` property for `Operation`, `Parameter`, `Path` and `Response` to now be
  `definitionFullyResolved` and now the `definition` property is the original, non-dereferenced value
- Fixed a bug where `date`/`date-time` formats were not validated properly _(PR #70)_
- Fixed a bug where `Path#getOperation` did not handle uppercase method
- Fixed a bug where `Sway#create` did not properly register custom validators _(Issue #53)_
- Fixed a bug where `Sway#create` with a relative `options.definition` did not take `options.jsonRefs.relativeBase`
  into account for the initial load
- Fixed a bug where identifying required parameters didn't work in all cases _(Issue #60)_
- Fixed a bug where we removed `String -> [Array|Object]` coercion to fix issue #46 but shouldn't had _(Issue #48)_'
- Moved all response-specific APIs from `Operation` to the `Response` type except `Operation#validateResponse` _(Issue #44)_
    - API Additions
        - `Operation#getResponse`
        - `Operation#getResponses`
    - API Changes
        - `Operation#getResponseExample` -> `Response#getExample`
        - `Operation#getResponseSample` -> `Response#getSample`
- Removed callback support for `Sway#create` _(Issue 51)_
- Removed plugin support _(Issue #55)_
- Removed approach that would overwrite `Operation.parameters` with the _composite parameters_ _(The previous approach
would set `Operation.parameters` to include all parameter definitions, even ones defined at the path level.  This could
be confusing.  `Operation.parameterObjects`, `Operation#getParameters` and `Operation#getParameter` already solve the
need to have a *composite view* for operation parameters.)_
- Removed `Parameter#getSchema` and `Parameter.computedSchema` in favor of using `Parameter.schema` for consistency
- Removed `SwaggerApi.resolved` in favor of `SwaggerApi.definitionFullyResolved` _(Object containing the Swagger
with all references fully resolved)_
- Updated `Operation#validateRequest`, `Operation#validateResponse`, `Parameter#getValue` and
  `Response#validateResponse` to work with mixed-case header names _(Issue #67)_
- Updated `SwaggerApi#validate` to include json-refs warnings as validation warnings
- Updated invalid/missing JSON References to be a structural validation errors like z-schema does
- Updated validation errors/warnings to no longer have `params` pruned _(Issue #61)_
- Updated validation errors/warnings to no longer have `schemaId` pruned when its value is not `undefined` _(Issue #61)_
- Updated validation to not stop at the first JSON Schema validation error _(Issue #63)_
- Various changes to all constructors in `lib/types` _(Should have no impact since these are technically internal)_

### v0.6.0 (2015-11-25)

- Remove logic to do type coercion when the expected type is unknown _(We use to assume that a missing `type` was of
`type` `object`.  This is wrong per JSON Schema which allows a missing `type` and handles it specially.)_

### v0.5.4 (2015-11-25)

- Fixed bug in error reporting when `Buffer` was converted to a `String` and failed type conversion

### v0.5.3 (2015-11-25)

- Fixed a bug with `String`->`Object` conversion resulting in unexpected response validation errors _(Issue #46)_

### v0.5.2 (2015-11-11)

- Added validator for empty path parameter declarations _(Issue #40)_
- Fixed a bug with validating strings that were not `date` or `date-time` format _(Issue #41)_
- Fixed a bug where passing a `Buffer` to `Operation#validateResposne` could result in unexpected schema validation failure _(Issue #42)_

### v0.5.1 (2015-11-03)

- Updated `Operation#validateResponse` to use the `default` response when validating a response code that isn't defined

### v0.5.0 (2015-11-02)

**Note:** This release changes how `Operation#validateResponse` works. Instead of throwing an `Error` whenver the API
is consumed when providing a status code that is not documented in Swagger, we now provide the error details in the
response structure. _(I realize I said I'd do my best to avoid breaking changes but this change was based on user
feedback and the chances of `v0.4.0` installations being out there are very small.)_

- Updated `Operation#validateResponse` to no longer throw an `Error` but instead to put the error details in the response structure

### v0.4.0 (2015-11-02)

**Note:** This release has a breaking change as documented below. I realize changing APIs should result in a major
version release but I did not want to force an early `v1.0.0` release just because of this. The possibility of
breaking API changes prior to `v1.0.0` were clearly mentioned on the project home page from day one. While I will
do my best to avoid this happening, this was one of those cases where for API consistency, the change was merited.

- Added `Operation#validateRequest` and `Operation#validateResponse` APIs
- Fixed issue with valid models being marked as inheriting circularly when an ancestor model has a circular reference _(Issue #38)_
- **(BREAKING)** Removed `SwaggerApi#getLastErrors` and `SwaggerApi#getLastWarnings` in favor of `SwaggerApi#validate`
  returning the validation results. This will make all of the validation APIs consistent in how they work.

### v0.3.3 (2015-10-23)

- Fixed issue with file parameters being marked as invalid _(Issue #37)_
- Fixed issue with optional parameters being marked as invalid _(Issue #34)_
- Fixed issue with `Parameter#getValue` not supporting non-plain object *(We need this for when passing in an `http.ClientRequest`) _(Issue #35)_
- Updated json-refs to fix a bug with remote reference errors _(Issue #36)_

### v0.3.2 (2015-10-14)

- Fixed sub-schema validation of properties with special names _(PR 30)_
- Updated Swagger 2.0 JSON Schema _(PR 31)_

### v0.3.1 (2015-09-30)

- Add support for `allowEmptyValue` for parameter value validation _(Issue #27)_
- Better integer validation for parameter values _(PR #26)_
- More human-readable errors related to JSON Schema validation when `anyOf` or `oneOf` validation fails _(Issue #15)_
- Update json-refs to work with `options.jsonRefs.location` having a hash _(Issue #24)_

### v0.3.0 (2015-09-18)

- Updated json-refs for service/web worker support _(Issues #22)_
- Updated z-schema to avoid throwing runtime errors on unknown formats _(Issues #20)_

### v0.2.3 (2015-08-31)

- Updated json-refs to fix a big bug in local reference resolution for remote documents _(See [json-refs/issues/30](https://github.com/whitlockjc/json-refs/issues/30))_

### v0.2.2 (2015-08-31)

- Fix a bug where missing `securityDefinitions` could result in a runtime error

### v0.2.1 (2015-08-26)

- Fix bug with loading relative references _(Issue #17)_
- Fix bug with loading YAML references _(Issue #17)_
- Make errors in `SwaggerApi#create` handleable _(Issue #16)_

### v0.2.0 (2015-08-25)

- Added `Path` object, `SwaggerApi#getPath(reqOrPath)` and `SwaggerApi#getPaths()`

### v0.1.0 (2015-08-12)

- Initial release
