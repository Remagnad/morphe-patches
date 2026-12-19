.class public final Lcom/honeyspace/ui/common/util/OverScroller$SplineOverScroller$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/util/OverScroller$SplineOverScroller;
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
    invoke-direct {p0}, Lcom/honeyspace/ui/common/util/OverScroller$SplineOverScroller$Companion;-><init>()V

    return-void
.end method

.method public static final synthetic access$getDeceleration(Lcom/honeyspace/ui/common/util/OverScroller$SplineOverScroller$Companion;I)F
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/util/OverScroller$SplineOverScroller$Companion;->getDeceleration(I)F

    move-result p0

    return p0
.end method

.method private final getDeceleration(I)F
    .locals 0

    if-lez p1, :cond_0

    const/high16 p0, -0x3b060000    # -2000.0f

    goto :goto_0

    :cond_0
    const/high16 p0, 0x44fa0000    # 2000.0f

    :goto_0
    return p0
.end method
