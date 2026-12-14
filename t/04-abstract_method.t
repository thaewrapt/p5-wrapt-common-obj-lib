#!/usr/bin/env perl

package test_fields;

use strict;
use warnings;

use lib './lib';

use Wrapt::Common::Obj::Test;

Wrapt::Common::Obj::Test->test_abstract_method();

Wrapt::Common::Obj::Test->done();

1;


