use Knight::Idempotent;
use Knight::Value;
use Knight::String;


## TODO: why cant lists be parameterized
sub cmp(@a, @b) {
	for ^(@a.elems min @b.elems) -> $i {
		my $result = @a[$i].cmp(@b[$i]);
		return $result if $result != Same;
	}

	@a.elems <=> @b.elems
}

unit class Knight::List does Knight::Idempotent[List#`([Knight::Value]), &cmp, * == *];

method new(*@args --> ::?CLASS)  {
	my @arg is Array[Knight::Value] = @args.Array;
	self.bless: value => @arg;
}

method gist(--> Str) {
	'[' ~ $!value».gist.join(", ") ~ ']'
}

method List(--> ::List) {
	$!value
}

method Str(--> Str) {
	$.join: "\n"
}

method join(Str $sep --> Str) {
	$!value.join: $sep
}

method add(Knight::Value $rhs --> ::?CLASS) {
	::?CLASS.new: |$!value, |$rhs.List
}

method mul(Knight::Value $rhs --> ::?CLASS) {
	::?CLASS.new: ($!value xx $rhs.Int).flat;
}

method pow(Knight::Value $rhs, --> Knight::Value) {
	Knight::String.new: self.join($rhs.Str)
}

#method postcircumfix:<[ ]>($start, $length) {
method get($start, $length) {
	::?CLASS.new: $!value[$start ..^ ($start + $length)]
}

method set($start, $length, $repl) {
	my $v = $!value.clone;
	$v.splice($start, $length, |$repl.List);
	::?CLASS.new: |$v
}
