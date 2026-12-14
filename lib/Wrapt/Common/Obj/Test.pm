#!/usr/bin/env perl

package Wrapt::Common::Obj::Test;

use strict;
use warnings;

# FIXME: I see more than one piece of code which could be reused to test similar modules, so we most probably need our own wrapper on top of Test::More.
use Test::More;

### Package to test
use constant OBJ_MODULE_NAME => 'Wrapt::Common::Obj';
use constant OBJ_MODULE_PATH => 'Wrapt/Common/Obj.pm';

### Abstract method tests
use constant ABSTRACT_MODULE_NAME => 'Wrapt::Common::Obj::Test::Abstract';
use constant ABSTRACT_MODULE_PATH => 'Wrapt/Common/Obj/Test/Abstract.pm';

use constant CONCRETE_MODULE_NAME => 'Wrapt::Common::Obj::Test::Concrete';
use constant CONCRETE_MODULE_PATH => 'Wrapt/Common/Obj/Test/Concrete.pm';

use constant ABSTRACT_METHOD_NAME => 'abstract_method';
use constant CONCRETE_METHOD_NAME => 'concrete_method';

### Field tests
use constant FIELDS_MODULE_NAME => 'Wrapt::Common::Obj::Test::Fields';
use constant FIELDS_MODULE_PATH => 'Wrapt/Common/Obj/Test/Fields.pm';
use constant VALID_FIELD_NAME => 'valid_field';
use constant INVALID_FIELD_NAME => 'invalid_field';

sub _test_use_helper {
	my $obj_module_name = shift();
	my $obj_module_path = shift();

	my $require_success = (require $obj_module_path);

	ok($require_success, "require '${obj_module_name}'");

	return $require_success;
}

sub test_use {
	my $obj_module_name = OBJ_MODULE_NAME();
	my $obj_module_path = OBJ_MODULE_PATH();

	my $use_success = _test_use_helper($obj_module_name, $obj_module_path);

	return $use_success;
}

# TODO: we could possibly add it as a main module method.
sub _get_accessor_from_field {
	my $field_name = shift();

	my $is_field_valid = ($field_name);

	unless ($is_field_valid) {
		warn "Invalid field name '${field_name}'.";

		return undef;
	}

	my $field_accessor = "_${field_name}";

	return $field_accessor;
}

# TODO: we could possibly add it to some common helper lib.
sub _dump_me {
	use Data::Dumper;

	my $the_dump = Dumper(\@_);

	return $the_dump;
}

# TODO: we could possibly add it as a main module method.
sub _is_of_class {
	my $obj = shift();
	my $class_name = shift();

	my $is_of_class = undef;

	my $is_obj_valid = (defined($obj) && ref($obj));
	my $is_class_name_valid = ($class_name);

	if (! $is_obj_valid) {
		# Wrong obj value has arrived.
		my $obj_dump = _dump_me($obj);

		warn "Wrong obj value: '${obj_dump}'.";
	}

	if (! $is_class_name_valid) {
		# Wrong class name has arrived.
		my $class_name_dump = _dump_me($class_name);

		warn "Wrong class name: '${class_name_dump}'.";
	}

	if (($is_obj_valid) && ($is_class_name_valid)) {
		$is_of_class = (ref($obj) eq $class_name);
	}

	return $is_of_class;
}

sub _test_new_helper {
	my $obj_module_name = shift();
	my $obj_module_path = shift();
	my $obj_class_name = shift();
	my $objref = shift();

	my $use_success = _test_use_helper($obj_module_name, $obj_module_path);

	if ($use_success) {
		my $new_success = undef;

		my $obj = $obj_module_name->new(@_);

		if (defined($objref)) {
			${$objref} = $obj;
		}

		my $is_obj_of_class = _is_of_class($obj, $obj_class_name);

		if (defined($is_obj_of_class)) {
			# _is_of_class() went smoothly
			$new_success = $is_obj_of_class;
		}
		else {
			warn "Couldn't check for an object's classname.";

			return undef;
		}

		ok($new_success, "${obj_module_name} -> new() constructs an object of the class '${obj_class_name}' ");

		return $new_success;
	}
	else {
		return $use_success;
	}

	return 1;
}

sub test_new {
	my $obj_module_name = OBJ_MODULE_NAME();
	my $obj_module_path = OBJ_MODULE_PATH();
	my $obj_class_name = OBJ_MODULE_NAME();

	my $new_success = _test_new_helper($obj_module_name, $obj_module_path, $obj_class_name, undef);

	return $new_success;
}

sub test_abstract_method {
	my $child_module_name = CONCRETE_MODULE_NAME();
	my $child_module_path = CONCRETE_MODULE_PATH();
	my $child_class_name = CONCRETE_MODULE_NAME();

	my $obj = undef;

	my $use_success = _test_new_helper($child_module_name, $child_module_path, $child_class_name, \$obj);

	if ($use_success) {
		my $abstract_method_name = ABSTRACT_METHOD_NAME();
		my $concrete_method_name = CONCRETE_METHOD_NAME();

		# FIXME: add a check if we can() call this method at all to differentiate for another kind or error
		eval {
			my $abstract_result = $obj->${abstract_method_name}();
		};

		# FIXME: should we check for a reason as well? Can we have more than one reason to fail here?
		my $abstract_method_fail = ($@);

		if ($abstract_method_fail) {
			warn "Failed to call a non-implemented abstract method '${abstract_method_name}' of an object, reason: '${@}'.";
		}

		ok($abstract_method_fail, 'Failed to call a non-implemented abstract method of an object.');

		# FIXME: add a check if we can() call this method at all to differentiate for another kind or error
		eval {
			my $concrete_result = $obj->${concrete_method_name}();
		};

		# FIXME: should we check for a reason as well? Can we have more than one reason to fail here?
		my $concrete_method_fail = ($@);

		if ($concrete_method_fail) {
			warn "Failed to call a non-implemented abstract method '${concrete_method_name}' of an object, reason: '${@}'.";
		}

		ok(! $concrete_method_fail, 'Successfully called an implemented abstract method of an object.');

		my $overall_test_result = (($abstract_method_fail) && (! $concrete_method_fail));

		return $overall_test_result;
	}
	else {
		return $use_success;
	}

	return 1;
}

sub _test_field_helper {
	my $obj = shift();
	my $field_name = shift();

	# TODO: we could possibly add it as a main module method.
	my $field_accessor = _get_accessor_from_field($field_name);

	my $is_valid_field_accessor = defined($field_accessor);

	unless ($is_valid_field_accessor) {
		warn "Couldn't get a field's accessor for the field '${field_name}'.";

		return $is_valid_field_accessor;
	}

	eval {
		my $field_value = $obj->${field_accessor}();
	};

	# FIXME: should we check for a reason as well? Can we have more than one reason to fail here?
	my $field_fail = ($@);

	if ($field_fail) {
		warn "Unable to access a field '${field_name}' of an object, reason: '${@}'.";
	}

	return $field_fail;
}

sub test_fields {
	my $child_module_name = FIELDS_MODULE_NAME();
	my $child_module_path = FIELDS_MODULE_PATH();
	my $child_class_name = FIELDS_MODULE_NAME();

	my $obj = undef;

	my $new_success = _test_new_helper($child_module_name, $child_module_path, $child_class_name, \$obj);

	# FIXME: add more cases for r/w and r/o fields for "external" interfaces/accessors, both read and write operations included.
	if ($new_success) {
		# Invalid field case
		my $invalid_field_name = INVALID_FIELD_NAME();

		my $invalid_field_fail = _test_field_helper($obj, $invalid_field_name);

		ok($invalid_field_fail, 'Failed to get an invalid field of an object.');

		# Valid field case
		my $valid_field_name = VALID_FIELD_NAME();

		my $valid_field_fail = _test_field_helper($obj, $valid_field_name);

		ok(! $valid_field_fail, 'Successfully got a valid field of an object.');

		# Overall result
		my $overall_test_result = (($invalid_field_fail) && (! $valid_field_fail));

		return $overall_test_result;
	}
	else {
		return $new_success;
	}

	return 1;
}

sub done {
	done_testing();
}

1;

