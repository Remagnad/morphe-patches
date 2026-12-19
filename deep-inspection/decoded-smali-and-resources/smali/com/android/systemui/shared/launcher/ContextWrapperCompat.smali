.class public Lcom/android/systemui/shared/launcher/ContextWrapperCompat;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDisplayId(Landroid/content/ContextWrapper;)I
    .locals 0

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getDisplayId()I

    move-result p0

    return p0
.end method
