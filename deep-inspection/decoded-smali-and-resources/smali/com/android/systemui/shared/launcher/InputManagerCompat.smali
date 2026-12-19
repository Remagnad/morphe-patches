.class public Lcom/android/systemui/shared/launcher/InputManagerCompat;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final INJECT_INPUT_EVENT_MODE_ASYNC:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static injectInputEvent(Landroid/view/InputEvent;I)Z
    .locals 2

    invoke-static {}, Landroid/hardware/input/InputManager;->getInstance()Landroid/hardware/input/InputManager;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {v0, p0, p1, v1}, Landroid/hardware/input/InputManager;->injectInputEvent(Landroid/view/InputEvent;II)Z

    move-result p0

    return p0
.end method
