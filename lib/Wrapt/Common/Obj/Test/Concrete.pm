package Wrapt::Common::Obj::Test::Concrete;

use strict;
use warnings;

#use constant COMMON_PARENT_CLASS_NAME => "Wrapt::Common::Obj";
#use constant ABSTRACT_PARENT_CLASS_NAME => "Wrapt::Common::Obj::Test::Abstract";

#my $common_parent_class = COMMON_PARENT_CLASS_NAME();
#my $abstract_parent_class = ABSTRACT_PARENT_CLASS_NAME();

use base qw(Wrapt::Common::Obj Wrapt::Common::Obj::Test::Abstract);

sub concrete_method {
	my $self = shift();

	# TODO: we could check for validity of $self here

	return $self;
}

1;

