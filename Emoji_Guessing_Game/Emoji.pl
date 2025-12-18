#!/usr/bin/perl
use strict;
use warnings;
use utf8;
binmode(STDOUT, ":utf8");

# Game data: emoji => answer
my %emoji_data = (
    '🚗💨' => 'fast car',
    '🌞🌊' => 'beach',
    '📖🛏️' => 'bedtime story',
    '💡⚡' => 'electricity',
    '🎸🎵' => 'music',
    '📱💬' => 'text message',
    '🍎🌳' => 'apple tree',
    '🎂🎉' => 'birthday party',
    '💪🏋️' => 'workout',
    '🍔🍟' => 'fast food'
);

print "🎮 Welcome to the Emoji Translator Game! 🎮\n";
print "=" x 40 . "\n";
print "Translate the emojis into words or phrases.\n";
print "Type 'quit' at any time to end the game.\n\n";

my $score = 0;
my @emojis = keys %emoji_data;

# Shuffle and iterate through emojis
foreach my $emoji (sort { rand() <=> rand() } @emojis) {
    print "\nWhat does this emoji mean? $emoji\n";
    print "Your answer (or type 'quit' to exit): ";
    
    my $answer = <STDIN>;
    chomp($answer);
    $answer = lc($answer);
    
    # Quit option
    if ($answer eq 'quit') {
        print "\nYou've chosen to end the game.\n";
        last;
    }
    
    # Check answer
    if ($answer eq $emoji_data{$emoji}) {
        print "✅ Correct! Well done!\n";
        $score++;
    } else {
        print "❌ Wrong! The correct answer was: $emoji_data{$emoji}\n";
    }
}

print "\n" . "=" x 40 . "\n";
print "🏆 Game Over! 🏆\n";
print "Your final score: $score / " . scalar(@emojis) . "\n";

if (scalar(@emojis) > 0) {
    my $percentage = int(($score / scalar(@emojis)) * 100);
    print "Percentage: $percentage%\n";
    
    if ($percentage == 100) {
        print "🌟 Perfect score! You're an emoji master!\n";
    } elsif ($percentage >= 80) {
        print "🎉 Great job! You know your emojis!\n";
    } elsif ($percentage >= 60) {
        print "👍 Good effort! Keep practicing!\n";
    } else {
        print "💪 Nice try! Play again to improve!\n";
    }
}

print "\nThanks for playing! 👋\n";