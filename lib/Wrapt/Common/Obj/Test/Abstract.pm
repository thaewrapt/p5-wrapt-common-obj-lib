package Wrapt::Common::Obj::Test::Abstract;

use strict;
use warnings;

#use constant PARENT_CLASS_NAME => "Wrapt::Common::Obj";

#my $parent_class = PARENT_CLASS_NAME();

use base qw(Wrapt::Common::Obj);

sub abstract_method {
	my $self = shift();

	# TODO: it's better to check for $self value

	$self->_abstract_method();
}

sub concrete_method {
	my $self = shift();

	# TODO: let's check for $self validity

	$self->_abstract_method();
}

1;

