#! -*-perl-*-

use v5.20;
use utf8;
use feature 'unicode_strings';
use CheckSpelling::Util;

package CheckSpelling::EnglishStem;

our $VERSION='0.1.0';

our $is_english = 1;

our ($ignore_pattern, $upper_pattern, $lower_pattern, $not_lower_pattern, $not_upper_or_lower_pattern, $punctuation_pattern);

my %english_patterns = (
  INPUT_IGNORE_PATTERN => q<[^a-zA-Z']>,
  INPUT_UPPER_PATTERN => '[A-Z]',
  INPUT_LOWER_PATTERN => '[a-z]',
  INPUT_NOT_LOWER_PATTERN => '[^a-z]',
  INPUT_NOT_UPPER_OR_LOWER_PATTERN => '[^A-Za-z]',
  INPUT_PUNCTUATION_PATTERN => q<'>,
);

sub init {
  $ignore_pattern = CheckSpelling::EnglishStem::get_from_env_or_english_fallback('INPUT_IGNORE_PATTERN');
  $upper_pattern = CheckSpelling::EnglishStem::get_from_env_or_english_fallback('INPUT_UPPER_PATTERN');
  $lower_pattern = CheckSpelling::EnglishStem::get_from_env_or_english_fallback('INPUT_LOWER_PATTERN');
  $not_lower_pattern = CheckSpelling::EnglishStem::get_from_env_or_english_fallback('INPUT_NOT_LOWER_PATTERN');
  $not_upper_or_lower_pattern = CheckSpelling::EnglishStem::get_from_env_or_english_fallback('INPUT_NOT_UPPER_OR_LOWER_PATTERN');
  $punctuation_pattern = CheckSpelling::EnglishStem::get_from_env_or_english_fallback('INPUT_PUNCTUATION_PATTERN');

  our $is_english = CheckSpelling::Util::get_val_from_env('IS_ENGLISH', -1);
  $is_english =
  (
    $ignore_pattern eq $english_patterns{'INPUT_IGNORE_PATTERN'} &&
    $upper_pattern eq $english_patterns{'INPUT_UPPER_PATTERN'} &&
    $lower_pattern eq $english_patterns{'INPUT_LOWER_PATTERN'} &&
    $not_lower_pattern eq $english_patterns{'INPUT_NOT_LOWER_PATTERN'} &&
    $not_upper_or_lower_pattern eq $english_patterns{'INPUT_NOT_UPPER_OR_LOWER_PATTERN'} &&
    $punctuation_pattern eq $english_patterns{'INPUT_PUNCTUATION_PATTERN'} &&
    1
  ) if $is_english == -1;
  return ($ignore_pattern, $upper_pattern, $lower_pattern, $not_lower_pattern, $not_upper_or_lower_pattern, $punctuation_pattern, $is_english);
}

sub get_from_env_or_english_fallback {
  my ($k) = @_;
  return CheckSpelling::Util::get_val_from_env($k, $english_patterns{$k});
}

sub stem {
  my ($token) = @_;
  if ($is_english) {
    $token =~ s/(?:'|$CheckSpelling::Util::rsqm)+(?:e?d|s)$//g; # need to reconsider for not English
    $token =~ s/^[^Ii]?'+//; # need to reconsider for French
  }
  return $token;
}

1;
