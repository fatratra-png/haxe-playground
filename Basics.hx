class Basics {
	static function main() {
		var name = "John Doe"; // inferred type
		var age:Int = 42; // explicit type
		final ROUNDED_PI = 3.14;
		var TVA:Float = 0.2;
		var active:Bool = true;
		var nothing:Null<Int> = null; // nullable Int

		// Strings:

		var sentence = 'Hello $name you will be ${age + 1} next year'; // interpolation needs single quotes
		var brut = "No interpolation with $name here";
		trace(sentence);
		trace(brut);

		// Conditions:

		var status = if (age >= 18) "majeur" else "mineur";
		trace(status);

		// Loops:
		for (i in 0...5)
			trace(i); // 0 to 4 -- 5 excluded
		for (fruit in ["mango", "banana"])
			trace(fruit);
		var i = 0;
		while (i <= 3) {
			trace(i);
			i++;
		}

		// Arrays and maps:
		var notes = [19, 20]; // This is an Array
		notes.push(20);
		trace(notes);
		var avgs = ["John" => 18.98, "Jane" => 18.97]; // Map<String,Float>
		for (student => avg in avgs) {
			trace('$student : $avg');
		}

		// Arrow functions:
		var square = (x:Int) -> x * x;
		var doubles = notes.map(n -> n * 2);
		var passing = notes.filter(n -> n >= 10);
	}
}
