.class public Lcom/android/systemui/shared/launcher/InputMethodServiceCompat;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final IME_VISIBLE:I = 0x2


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static canImeRenderGesturalNavButtons()Z
    .locals 1

    invoke-static {}, Landroid/inputmethodservice/InputMethodService;->canImeRenderGesturalNavButtons()Z

    move-result v0

    return v0
.end method
