#!/usr/bin/env perl

package Wrapt::Common::Obj;

use strict;
use warnings;

use fields qw();

# TODO: bump to next major when other TODOs/FIXMEs are done, bump to next minor for any other change.
our $VERSION = "0.9.0";

# Diagnostics: how many caller frames to unwind.
use constant CALLER_FRAMES_TO_GO_BACK => 1;

### Methods

# Generic constructor.
sub new {
	my $self = shift();

	# TODO: check for validity of $self
	# TODO: look into "my [type] $variable" syntax
	
	unless (ref($self)) {
		$self = fields::new($self);
	}
	
	return $self;
}

# Field accessor for instances, we should use it instead of direct access.
# TODO: add higher level accessors for both RW and RO access.
sub _field_value {
	my $self = shift();

	# TODO: validate $self
	
	my $field = shift();
	my $value = shift();

	# TODO: validate $field

	my $is_setter = (defined($value)); 

	if ($is_setter) {
		$self->{$field} = $value;
	}

	my $current_value = $self->{$field};

	return $current_value;
}

# Field accessor for classes, we should use it instead of direct access.
# TODO: add higher level accessors for both RW and RO access.
sub _class_value {
	my $self = shift();
	my $field = shift();
	my $value = shift();

	# TODO: validate $field

	my $class = $self;

	if (ref($self)) {
		$class = ref($self);
	}

	my $is_setter = defined($value);

no strict qw(refs);
	if ($is_setter) {
		$class->{$field} = $value;
	}

	$value = $class->{$field};
use strict qw(refs);

	return $value;
}

# This method is used for abstract class definition, implementation must overload it.
sub _abstract_method {
	my $self = shift();

	my $caller_info = _get_unwind_caller_info();

	die "Tried to call an abstract method, either a bad call or an absense of a concrete implementation of one, caller info: [${caller_info}].";
}

# Method which is marked as unsupported in current implementation, still could be called in a generic workflow and processed as if it's just failing.
sub _unsupported_method {
	my $self = shift();

	my $caller_info = _get_unwind_caller_info();

# FIXME: this is only needed for debug, should we make a separate debug_warn() or something?
#	warn "This method is unsupported in this particular implementation, caller info: [${caller_info}].";

	return undef;
}

# Method which is still to be implemented.
sub _wip_method {
	my $self = shift();

	my $caller_info = _get_unwind_caller_info();

# FIXME: this is only needed for debug, should we make a separate debug_warn() or something?
#	warn "This method is still work in progress in this particular implementation, caller info: [${caller_info}].";

	return undef;
}

### Helpers

# Caller info for diagnostics.
# FIXME: more explanation.
sub _get_unwind_caller_info {
	# NOTE: +1 because this sub adds one.
	my $frames_to_go_back = CALLER_FRAMES_TO_GO_BACK() + 1;
	my @caller = map {
		(defined($_) && $_) || 'undef'
	} caller($frames_to_go_back);

	my $caller_info = join(' - ', @caller);

	return $caller_info;
}

1;

