#import "rtcRootListController.h"
#import <spawn.h>
#import <sys/wait.h>

@implementation rtcRootListController

- (NSArray *)specifiers {
    if (!_specifiers) {
        _specifiers = [self loadSpecifiersFromPlistName:@"Root" target:self];
    }
    return _specifiers;
}

- (void)respring {
    pid_t pid = 0;
    int status = 0;
    const char *args[] = { "sbreload", NULL };
    posix_spawn(&pid, "/usr/bin/sbreload", NULL, NULL, (char * const *)args, NULL);
    if (pid > 0) {
        waitpid(pid, &status, 0);
    }
}

@end
