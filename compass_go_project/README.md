# Important Information!

## Steps to Add an Blueprint
1. Go into `items.json` and clone from an existing icon **AND** blueprint pair.
2. Modify the data values to fit the desired icon to be added.
    - Icon MUST exist based on the MUI Icons.
    - The 'icon' value must match between the icon and blueprint.
3. Add a recipe for said icon in the recipes area of `items.json`.
4. Go into `lib/utils/icon_registry.dart` and add in the icon to the mapping.
