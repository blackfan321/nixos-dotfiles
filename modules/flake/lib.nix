{ lib, ... }:

{
  _module.args.mkGnomeLocation =
    {
      name,
      lat,
      lng,
      level ? 2,
    }:
    let
      gv = lib.gvariant;
    in
    gv.mkVariant (
      gv.mkTuple [
        (gv.mkUint32 level)
        (gv.mkVariant (
          gv.mkTuple [
            name
            ""
            false
            (gv.mkArray [
              (gv.mkTuple [
                lat
                lng
              ])
            ])
            (gv.mkEmptyArray (
              gv.type.tupleOf [
                gv.type.double
                gv.type.double
              ]
            ))
          ]
        ))
      ]
    );
}
