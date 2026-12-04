#!/usr/bin/env perl
use strict;
use warnings;
use Test::More;
use File::Find ();

# Collect the modules under lib/ and leave @INC alone: a search under
# local @INC = ('lib') breaks Cwd on MSWin32, which loads Win32.pm lazily.
my @modules;
File::Find::find(
  {
    no_chdir => 1,
    wanted   => sub {
      return unless /\.pm\z/;
      ( my $module = $File::Find::name ) =~ s{\Alib/}{};
      $module =~ s{\.pm\z}{};
      $module =~ s{/}{::}g;
      push @modules, $module;
    },
  },
  'lib',
);

ok scalar @modules, 'found the modules under lib/';
require_ok($_) for sort @modules;

done_testing;
