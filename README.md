# nl-bwb

Use this package when you take the identifier of a regulation or treaty in the Basiswettenbestand (BWB), the database behind wetten.overheid.nl, as text and need to know it is well-formed. Start from `NL.BWB`. A value that passes is well-formed. It is not necessarily issued.

## Laws

- Text is never cleaned up. Spaces and lowercase letters are refused, and `value` holds the text exactly as given.
- `NL.BWB` takes exactly 11 characters: uppercase `BWBR` for a national regulation or `BWBV` for a treaty, then seven ASCII digits, as in `BWBR0003045`. Length is checked before shape.
- The few older `BWBW` numbers in the database, such as `BWBW5113`, have fewer digits and are refused.
