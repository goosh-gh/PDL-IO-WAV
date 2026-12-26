use strict;
use warnings;
use ExtUtils::MakeMaker;
use PDL::Core::Dev;

# register the functions for help and apropos of the PDL shell (PDL 2.105 or later)
{
    package MY;
    sub postamble { PDL::Core::Dev->can('pdldoc_add') ? PDL::Core::Dev::pdldoc_add() : '' }
}

WriteMakefile(
    NAME             => 'PDL::IO::WAV',
    AUTHOR           => 'goosh_cpan <goosh@cpan.org>',
    VERSION_FROM     => 'lib/PDL/IO/WAV.pm',
    ABSTRACT_FROM    => 'lib/PDL/IO/WAV.pm',
    LICENSE          => 'perl_5',
    MIN_PERL_VERSION => '5.016',
    CONFIGURE_REQUIRES => {
        'ExtUtils::MakeMaker' => '0',
        'PDL'                 => '2.085',
    },
    PREREQ_PM => {
        'PDL'      => '2.085',
        'Carp'     => '0',
        'Exporter' => '0',
    },
    TEST_REQUIRES => {
        'Test::More' => '0.98',
        'File::Temp' => '0',
        'JSON::PP'   => '0',
        'FindBin'    => '0',
    },
    META_MERGE => {
        'meta-spec' => { version => 2 },
        prereqs => {
            runtime => {
                recommends => { 'File::Map' => '0' },   # rwav(mmap => 1)
            },
        },
        resources => {
            repository => { type => 'git', url => 'https://github.com/goosh-gh/PDL-IO-WAV.git',
                            web => 'https://github.com/goosh-gh/PDL-IO-WAV' },
            bugtracker => { web => 'https://github.com/goosh-gh/PDL-IO-WAV/issues' },
        },
    },
    test  => { TESTS => 't/*.t' },
    dist  => { COMPRESS => 'gzip -9f', SUFFIX => 'gz' },
    clean => { FILES    => 'PDL-IO-WAV-*' },
);
