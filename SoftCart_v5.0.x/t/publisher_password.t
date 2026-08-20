#!/usr/bin/env perl
use strict;
use warnings;
use FindBin;
use Test::More;

my $pkg = "$FindBin::Bin/..";

#------------------------------------------------------------------------------
# All OS packages ship publisher-password in pnpsoftcart.cfg
#------------------------------------------------------------------------------

my @cfgs = (
  "$pkg/src/perl/pnpsoftcart.cfg",
  "$pkg/src/winnt/pnpsoftcart.cfg",
  "$pkg/src/freebsd/pnpsoftcart.cfg",
  "$pkg/src/solaris/pnpsoftcart.cfg",
);

for my $cfg (@cfgs) {
  ok( -f $cfg, "cfg exists: $cfg" );
  my $text = do { local $/; open my $fh, '<', $cfg or die $!; <$fh> };
  like( $text, qr/^publisher-password\t/m, "$cfg has publisher-password field" );
  unlike( $text, qr/^;publisher-password/m, "$cfg publisher-password is not commented out" );
}

#------------------------------------------------------------------------------
# Perl helper posts publisher-password on the Remote API body
#------------------------------------------------------------------------------

{
  my $posted;
  my $addr;

  require "$pkg/src/perl/pnpremote.pm";
  no warnings qw(redefine once);
  *pnpremote::formpost = sub {
    ($addr, my %output) = @_;
    $posted = \%output;
    return 'FinalStatus=success&success=yes&auth-code=TST123';
  };

  my $payment = pnpremote->new(
    'publisher-name'     => 'testacct',
    'publisher-password' => 's3cret!pass',
    'publisher-email'    => 'ops@example.com',
    'mode'               => 'auth',
    'card-number'        => '4111111111111111',
    'card-exp'           => '12/30',
    'card-amount'        => '1.00',
  );
  $payment->purchase();

  like( $addr, qr{pnpremote\.cgi}, 'purchase posts to Remote API URL' );
  is( $posted->{'publisher-name'},     'testacct',     'POST includes publisher-name' );
  is( $posted->{'publisher-password'}, 's3cret!pass',  'POST includes publisher-password' );
}

#------------------------------------------------------------------------------
# Config loader keeps Remote Client Password characters
#------------------------------------------------------------------------------

{
  my $pl = do { local $/; open my $fh, '<', "$pkg/src/perl/pnpsoftcart.pl" or die $!; <$fh> };
  ok( $pl =~ /sub sanitize_pair/, 'pnpsoftcart.pl defines sanitize_pair' );
  ok( $pl =~ /publisher-password/, 'pnpsoftcart.pl references publisher-password' );

  # Recreate sanitize_pair from the script by eval of the subroutine only.
  my ($sub) = $pl =~ /(sub sanitize_pair \{.*?\n\})/s;
  ok( $sub, 'extracted sanitize_pair' );
  eval $sub;  ## no critic
  die $@ if $@;

  my ( $k, $v ) = sanitize_pair( 'publisher-password', "Ab#1!_-\@~" );
  is( $k, 'publisher-password', 'sanitize keeps publisher-password key' );
  is( $v, "Ab#1!_-\@~",         'sanitize does not strip password punctuation' );

  my ( $k2, $v2 ) = sanitize_pair( 'publisher-name', 'acct;drop' );
  is( $v2, 'acctdrop', 'non-password values still filtered' );
}

done_testing();
