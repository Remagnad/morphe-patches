.class public Lcom/android/systemui/shared/launcher/DisplayCompat;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final TYPE_INTERNAL:I = 0x1


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getType(Landroid/view/Display;)I
    .locals 0

    invoke-virtual {p0}, Landroid/view/Display;->getType()I

    move-result p0

    return p0
.end method

.method public static getUniqueId(Landroid/view/Display;)Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Landroid/view/Display;->getUniqueId()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
