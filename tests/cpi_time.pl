#!/usr/bin/perl -w
#
#indx#	cpi_time.pl - Software to test cpi_time.pm
#@HDR@	$Id$
#@HDR@
#@HDR@	Copyright (c) 2026 Christopher Caldwell (Christopher.M.Caldwell0@gmail.com)
#@HDR@
#@HDR@	Permission is hereby granted, free of charge, to any person
#@HDR@	obtaining a copy of this software and associated documentation
#@HDR@	files (the "Software"), to deal in the Software without
#@HDR@	restriction, including without limitation the rights to use,
#@HDR@	copy, modify, merge, publish, distribute, sublicense, and/or
#@HDR@	sell copies of the Software, and to permit persons to whom
#@HDR@	the Software is furnished to do so, subject to the following
#@HDR@	conditions:
#@HDR@	
#@HDR@	The above copyright notice and this permission notice shall be
#@HDR@	included in all copies or substantial portions of the Software.
#@HDR@	
#@HDR@	THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY
#@HDR@	KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE
#@HDR@	WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE
#@HDR@	AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT
#@HDR@	HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY,
#@HDR@	WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING
#@HDR@	FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
#@HDR@	OTHER DEALINGS IN THE SOFTWARE.
#
#hist#	2026-10-16 - Christopher.M.Caldwell0@gmail.com - Created header
########################################################################
#doc#	Software to test cpi_time.pm
########################################################################

use strict;

use lib "/usr/local/lib/perl";

use cpi_file qw( fatal cleanup );
use cpi_arguments qw( parse_arguments );
use cpi_time qw( parsedate time_string );
use cpi_vars;

our %ARGS;
our @problems;
our $exit_status = 0;

#########################################################################
#	Print an error message and show how to invoke us.		#
#########################################################################
sub usage
    {
    &fatal( @_, "Usage:  $cpi_vars::PROG <argument>",
        "where <argument> is of:",
	"	-input_string <string>",
	"	-output_string <descriptor string>",
	"	-verbosity 0|1" );
    };

#########################################################################
#	Main								#
#########################################################################
%ARGS = &parse_arguments({
    switches=>
    	{
	"input_string"	=> "",
	"output_string"	=> "%04d-%02d-%02d %02d:%02d:%02d.%d",
	"verbosity"	=> 0
	}
    });
$cpi_vars::VERBOSITY = $ARGS{verbosity};

my $time_from_epoch = &parsedate(
    $ARGS{input_string} eq ""
    ? time()
    : $ARGS{input_string} );
my $string = &time_string( $ARGS{output_string}, $time_from_epoch );

print "$time_from_epoch = $string\n";
print "$time_from_epoch = ".localtime($time_from_epoch)."\n";
&cleanup( $exit_status );
