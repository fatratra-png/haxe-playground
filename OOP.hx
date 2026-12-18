interface Printable {
	function print():String;
}

class Person {
	public final name:String;
	var birth:Int;

	public function new(name:String,birth:Int){
    this.name = name;
    this.birth = birth;
	}

	public function age(year:Int):Int{
	  return year - birth;
	}
}

class Student extends Person implements Printable{
  public var notes(default,null):Array<Float> = [];
  public var avg(get,never):Float;
  public function new(name:String,birth:Int){
    super(name,birth);
  }

  function get_avg():Float{
    if(notes.length==0)return 0;
    var total = 0.0;
    for (n in notes){
      total+=n;
    }
    return total/notes.length;
  }

  public function add_note(note:Float){
    if(note<0 || note>20) throw new InvalidNote('Expected: n in [0;20], Actual: $note');

    notes.push(note);
  }

  public function print() return '$name (${Std.string(avg)})';

  public static function fromCsv(line:String):Student{
    var part = line.split(";");
    return new Student(part[0],Std.parseInt(part[1]));
  }
}

class InvalidNote extends haxe.Exception {}

class OOP {
  static function main() {
    var e = new Student("Hery",2004);
    e.add_note(19);
    trace(e.print());
  }
}
