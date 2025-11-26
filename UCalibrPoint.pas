unit UCalibrPoint;

interface
uses   System.Generics.Collections;

type
  TCalibrPoint = record
    Plotn: Double;
    Schet: Double;
    k: Double;
    b: Double;
  end;

  TCalibrPointList = TList<TCalibrPoint>;

implementation

end.
