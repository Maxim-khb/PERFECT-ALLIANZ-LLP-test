#!/usr/bin/perl

BEGIN {
   use CGI::Carp qw(fatalsToBrowser);
} 

###########################
use utf8;
use JSON;
use MyHTML;
###########################

#--- Global variables ----
our %init = ();
do "$cgipath/_config/config.pl"  || die;

#--- Get variables + read cookies (cookid) ----
my %vars = ();


#++++++++++++++++++++++
print_header("Test","");
print <<END;
<link rel='stylesheet' type='text/css' href='/my.css?rnd=$rnd'>
</head><body class="bg-my"><script src="/design/bootstrap_5.1.0/js/bootstrap.bundle.min.js"></script>
END
print_top_menu("home","Test <sup></sup>");
#++++++++++++++++++++++





#+++++++++++++++++++++++++++++++++
print_footer();
#+++++++++++++++++++++++++++++++++
