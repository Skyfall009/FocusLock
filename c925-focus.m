
#import <Foundation/Foundation.h>
#import <AVFoundation/AVFoundation.h>
#import <stdio.h>
#import <string.h>

int main(int argc, const char *argv[]) {
    @autoreleasepool {
        if (argc != 2 ||
            (strcmp(argv[1], "on") != 0 &&
             strcmp(argv[1], "off") != 0 &&
             strcmp(argv[1], "status") != 0)) {
            fprintf(stderr, "Usage: c925-focus on|off|status\n");
            return 2;
        }

        AVCaptureDeviceDiscoverySession *session =
            [AVCaptureDeviceDiscoverySession
                discoverySessionWithDeviceTypes:@[
                    AVCaptureDeviceTypeExternal
                ]
                mediaType:AVMediaTypeVideo
                position:AVCaptureDevicePositionUnspecified];

        AVCaptureDevice *camera = nil;

        for (AVCaptureDevice *device in session.devices) {
            if ([device.localizedName containsString:@"C925e"]) {
                camera = device;
                break;
            }
        }

        if (!camera) {
            fprintf(stderr, "Logitech C925e not found.\n");
            return 1;
        }

        if (strcmp(argv[1], "status") == 0) {
            AVCaptureFocusMode mode = camera.focusMode;

            if (mode == AVCaptureFocusModeLocked) {
                puts("off");
            } else if (mode == AVCaptureFocusModeContinuousAutoFocus) {
                puts("on");
            } else {
                fprintf(stderr, "Focus mode is neither on nor off.\n");
                return 3;
            }

            return 0;
        }

        AVCaptureFocusMode requestedMode =
            (strcmp(argv[1], "on") == 0)
                ? AVCaptureFocusModeContinuousAutoFocus
                : AVCaptureFocusModeLocked;

        if (![camera isFocusModeSupported:requestedMode]) {
            fprintf(stderr,
                    "Requested focus mode is not supported.\n");
            return 3;
        }

        NSError *error = nil;

        if (![camera lockForConfiguration:&error]) {
            fprintf(stderr, "Configuration error: %s\n",
                    error.localizedDescription.UTF8String);
            return 4;
        }

        camera.focusMode = requestedMode;
        [camera unlockForConfiguration];

        puts(strcmp(argv[1], "on") == 0 ? "on" : "off");
        return 0;
    }
}
