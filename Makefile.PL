#!/usr/bin/env perl

package Wrapt::Common::Obj::Makefile;

use strict;
use warnings;

use ExtUtils::MakeMaker;

WriteMakefile(
	'NAME' => 'Wrapt::Common::Obj',
	'VERSION_FROM' => 'lib/Wrapt/Common/Obj.pm'
);

1;

