.class public Lcom/android/systemui/shared/launcher/ActivityManagerCompat;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static deviceSupportsMultiWindow(Landroid/content/Context;)Z
    .locals 0

    invoke-static {p0}, Landroid/app/ActivityTaskManager;->deviceSupportsMultiWindow(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method public static supportsMultiWindow(Landroid/content/Context;)Z
    .locals 0

    invoke-static {p0}, Landroid/app/ActivityTaskManager;->supportsMultiWindow(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method
