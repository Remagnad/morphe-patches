.class public final Lcom/android/systemui/shared/rotation/RotationUtil$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/shared/rotation/RotationUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/android/systemui/shared/rotation/RotationUtil$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getFloatingButtonPosition()I
    .locals 0

    invoke-static {}, Lcom/android/systemui/shared/rotation/RotationUtil;->access$getFloatingButtonPosition$cp()I

    move-result p0

    return p0
.end method

.method public final isRotationCCW(II)Z
    .locals 0

    invoke-static {}, Lcom/android/systemui/shared/rotation/RotationUtil;->access$getCcwCheckArray$cp()[[Z

    move-result-object p0

    aget-object p0, p0, p1

    aget-boolean p0, p0, p2

    return p0
.end method

.method public final setFloatingButtonPosition(I)V
    .locals 0

    invoke-static {p1}, Lcom/android/systemui/shared/rotation/RotationUtil;->access$setFloatingButtonPosition$cp(I)V

    return-void
.end method

.method public final setFloatingRotationButtonPosition(II)V
    .locals 7

    const/16 v0, 0x35

    const/16 v1, 0x33

    const/16 v2, 0x53

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    const/16 v6, 0x55

    if-eqz p1, :cond_3

    if-eq p1, v5, :cond_2

    if-eq p1, v4, :cond_1

    if-eq p1, v3, :cond_0

    :goto_0
    move v0, v6

    goto :goto_1

    :cond_0
    if-eqz p2, :cond_5

    if-eq p2, v5, :cond_4

    if-eq p2, v4, :cond_6

    goto :goto_0

    :cond_1
    if-eqz p2, :cond_4

    if-eq p2, v5, :cond_6

    if-eq p2, v3, :cond_5

    goto :goto_0

    :cond_2
    if-eqz p2, :cond_6

    if-eq p2, v4, :cond_5

    if-eq p2, v3, :cond_4

    goto :goto_0

    :cond_3
    if-eq p2, v5, :cond_5

    if-eq p2, v4, :cond_4

    if-eq p2, v3, :cond_6

    goto :goto_0

    :cond_4
    move v0, v1

    goto :goto_1

    :cond_5
    move v0, v2

    :cond_6
    :goto_1
    invoke-virtual {p0, v0}, Lcom/android/systemui/shared/rotation/RotationUtil$Companion;->setFloatingButtonPosition(I)V

    return-void
.end method
