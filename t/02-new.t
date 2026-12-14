#!/usr/bin/env perl

package new_test;

use strict;
use warnings;

use lib './lib';

use Wrapt::Common::Obj::Test;

Wrapt::Common::Obj::Test->test_new();

Wrapt::Common::Obj::Test->done();

1;


