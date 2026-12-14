#!/usr/bin/env perl

package use_test;

use strict;
use warnings;

use lib './lib';

use Wrapt::Common::Obj::Test;

Wrapt::Common::Obj::Test->test_use();

Wrapt::Common::Obj::Test->done();

1;

