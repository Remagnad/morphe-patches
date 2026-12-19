.class public final Lcom/honeyspace/common/utils/SupportedGridStyle$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/common/utils/SupportedGridStyle;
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
    invoke-direct {p0}, Lcom/honeyspace/common/utils/SupportedGridStyle$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final isLargeTablet(D)Z
    .locals 2

    const-wide/high16 v0, 0x402c000000000000L    # 14.0

    cmpl-double p0, p1, v0

    if-ltz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final isMediumTablet(D)Z
    .locals 2

    const-wide/high16 v0, 0x4024000000000000L    # 10.0

    cmpl-double p0, p1, v0

    if-ltz p0, :cond_0

    const-wide/high16 v0, 0x402c000000000000L    # 14.0

    cmpg-double p0, p1, v0

    if-gez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final isSmallTablet(D)Z
    .locals 2

    const-wide/high16 v0, 0x4024000000000000L    # 10.0

    cmpg-double p0, p1, v0

    if-gez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
