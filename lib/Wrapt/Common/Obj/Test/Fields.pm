package Wrapt::Common::Obj::Test::Fields;

use strict;
use warnings;

use constant PARENT_CLASS_NAME => "Wrapt::Common::Obj";

my $parent_class = PARENT_CLASS_NAME();

use base qw(Wrapt::Common::Obj);

use fields qw(_valid_field);

sub valid_field_readwrite {
	my $self = shift();
	my $value = shift();

	my $current_package = __PACKAGE__();

	my $is_self_valid = (defined($self) && (ref($self) eq $current_package));

	unless ($is_self_valid) {
		warn "Can't get a readwrite field's value, wrong call to the method: expecting object of class '${current_package}' but got only '${self}'.";

		return undef;
	}

	return $self->_valid_field($value);
}

sub valid_field_readonly {
	my $self = shift();

	my $current_package = __PACKAGE__();

	my $is_self_valid = (defined($self) && (ref($self) eq $current_package));

	unless ($is_self_valid) {
		warn "Can't get a readonly field's value, wrong call to the method: expecting object of class '${current_package}' but got only '${self}'.";

		return undef;
	}

	return $self->_valid_field();
}

sub _valid_field {
	my $self = shift();

	my $current_package = __PACKAGE__();

	my $is_self_valid = (defined($self) && (ref($self) eq $current_package));

	unless ($is_self_valid) {
		warn "Can't get a field's value [for inner purposes], wrong call to the method: expecting object of class '${current_package}' but got only '${self}'.";

		return undef;
	}

	my $field = '_valid_field';
	my $value = shift();

	return $self->_field_value($field, $value);
}

1;

