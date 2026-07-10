package MyHTML;
require Exporter;
@ISA = qw(Exporter);
@EXPORT = qw(print_header print_top_menu print_footer);


#################################
use Time::localtime 'localtime';
use Time::Local;
#################################


#--- Header for INDEX page ---
###############
sub print_header {
    my ($title,$path,$cookie) = @_;


    if( scalar @{ $cookie } ){

        print "Content-type: text/html\n";
        foreach my $cook (@{ $cookie }) {
            print "Set-cookie: $cook\n";
        }
        print "\n";

    }else{
        print "Content-type: text/html\n\n"; 
    }


    my %hash = ();
    my ($key,$value);
    $hash{descr} = "";
    $hash{keywords} = "";


    ##########
    print <<END;

<!doctype html>
<html lang='en'>
<head>
<title>$title</title>
 <meta name="google-site-verification" content="***" />
 <meta name='title' content='$title'>
 <meta name='description' content='$hash{descr}'>
 <meta name='keywords' content='$hash{keywords}'>
 <meta name='author' content='***'>
 <meta name="robots" content="index, follow">
 <meta http-equiv="pragma" content="no-cache">
 <meta http-equiv="cache-control" content="no-store, must-revalidate"> 
 <meta name="viewport" content="width=device-width, initial-scale=1.0">
 <meta http-equiv="Content-Type" content="text/html; charset=utf-8">
 <link rel="canonical" href="***">
 <link rel="icon" href="/favicon.ico" type="image/x-icon">
 <link rel="shortcut icon" href="/favicon.ico" type="image/x-icon">
 <link href="$path/design/bootstrap_5.1.0/css/bootstrap.min.css" rel="stylesheet">
 <script type='text/javascript' src='/myajax.js'></script>
 <script type='text/javascript' src='/design/jquery-3.7.0.min.js'></script>


 <SCRIPT>
 var start = new Date().getTime();
 var time = 10;
 var timeout = 90000; 
 var mydata = '';

 function mytimer() {
     if (time >= timeout) {
         time = 0;
     } else {
         if (time == 0) {
             mydata = '';
             \$.get( "/_engine.json", function( data ) {

             }, "json" );
         }
         time += 3000;
     }
     window.setTimeout(mytimer, 3000);
 }
 window.setTimeout(mytimer, 3000);
 </SCRIPT>



END
##########

}


#--- Common Users Menu ---
###############
sub print_top_menu {
    my ($key,$title,$ses) = @_;

    my @menu = ();
    ############################################
    if ($$ses{jid}) {
        if ($$ses{jstatus} > 5) {
            push @menu, "setting|$$ses{jnick}|/";
        }else {
            push @menu, "setting|$$ses{jnick}|/favorites.html";
        }
    }
    ############################################

    my @submenu = ();
    ############################################
    push @submenu, "home|Home|/index.html";
    push @submenu, "--|--|--";

    ############################################


    print "<main>";

      print "<div class='container shadow-lg rounded px-0' style='$$ses{editstyle}'>";
        print "<div class='mx-0' style='background-image: linear-gradient(rgba(255,236,159,0.1) 0%,rgba(255,236,159,1) 100%), url(/design/images/bg_top.jpg); background-position: top; background-repeat: repeat-x; height: 38px;'></div>";
        print "<header class='d-flex flex-wrap justify-content-center pb-3 mb-4  mx-3 border-bottom'>";
          print "<a href='/' class='d-flex align-items-center mb-3 mb-md-0 me-md-auto text-dark text-decoration-none'>";
            print "<img src='/design/images/mc_logo.png' class='bi me-2' width='40' height='40' alt='logo'>";
            print "<span class='fs-4'>$title <div style='font-size:8pt;'>***</div></span>";
          print "</a>";

          print "<ul class='nav nav-pills'>";

            #--- menu ----------------
            foreach my $string (@menu) {
                my ($akey,$aname,$alink) = split(/\|/,$string);
                print "<li class='nav-item";
                 print " top_menu" if $key eq $akey;
                 print "'><a href='$alink' title='$aname' class='nav-link";
                 print " active" if $key eq $akey;
                print "'>$aname</a></li>";
            } 

            print "&nbsp; &nbsp;";
            print "<div class='flex-shrink-0 dropdown'>";
              print "<a href='#' class='d-block link-dark text-decoration-none dropdown-toggle' id='dropdownMenu' data-bs-toggle='dropdown' aria-expanded='false'>";
                print "<img src='/design/images/mc_menu.png' alt='menu' width='32' height='32' class='rounded-circle my_logo'>";
              print "</a>";
              print "<ul class='dropdown-menu text-small shadow' aria-labelledby='dropdownMenu'>";

                #--- submenu ----------------
                foreach my $string (@submenu) {
                    my ($akey,$aname,$alink) = split(/\|/,$string);
                    if ($akey eq '--') {
                        print "<li><hr class='dropdown-divider'></li>";
                    }else {
                        print "<li><a class='dropdown-item";
                         print " active" if $key eq $akey;
                        print "' href='$alink' title='$aname'>$aname</a></li>";
                    }
                } 

              print "</ul>";
            print "</div>";

          print "</ul>";
        print "</header>";
        print "<A name='0'></A>";
}



#--- Common Footer ---
###############
sub print_footer {
    my ($name) = @_;

    my $obj_time = localtime(time);
    my $yyyy = sprintf("%4d",$obj_time->year() + 1900);


    ##########
    print <<END;

    <footer class="py-4 mx-3">
        <button type="button" class="btn rounded-circle btn-primary float-end my_btntop shadow" onclick="window.scrollTo({ top: 0, behavior: 'smooth' });">Go Top</button>
        <div class="float-end my_copy_text" title="***">&copy; 2026-$yyyy &nbsp; &nbsp;</div>

        <br>
    </footer>
    <div class="mx-0" style="background-image: linear-gradient(rgba(255,236,159,0.5) 0%,rgba(255,255,255,0.01) 100%), url(/design/images/bg_bottom2.jpg); height: 98px;">
     <br>
    </div>

  </div>

</main>


</body>
</html>

END
##########

}





1;


