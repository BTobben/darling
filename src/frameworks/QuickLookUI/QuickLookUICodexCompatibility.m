#import <Foundation/Foundation.h>
#import <AppKit/AppKit.h>

/*
 * Temporary Darling/Electron smoke-test shim.
 * Provides QLPreviewPanel for Electron Framework dynamic loading.
 * No real QuickLook preview behavior is implemented.
 */

@interface QLPreviewPanel : NSPanel
+ (QLPreviewPanel *)sharedPreviewPanel;
+ (BOOL)sharedPreviewPanelExists;
- (void)reloadData;
- (void)refreshCurrentPreviewItem;
@end

@implementation QLPreviewPanel

+ (QLPreviewPanel *)sharedPreviewPanel {
    static QLPreviewPanel *panel = nil;
    if (!panel) {
        panel = [[self alloc] init];
    }
    return panel;
}

+ (BOOL)sharedPreviewPanelExists {
    return NO;
}

- (void)reloadData {
}

- (void)refreshCurrentPreviewItem {
}

@end
