.class public abstract Lcom/honeyspace/ui/common/drag/DragVIProvider;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/drag/DragVIProvider$DragScaleDown;,
        Lcom/honeyspace/ui/common/drag/DragVIProvider$DragScaleUp;,
        Lcom/honeyspace/ui/common/drag/DragVIProvider$DragTransition;
    }
.end annotation


# instance fields
.field private final duration:J

.field private final fromValueF:F

.field private final interpolator:Landroid/view/animation/PathInterpolator;

.field private final startDelay:J

.field private final toValueF:F


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/honeyspace/ui/common/drag/DragVIProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public getDuration()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/ui/common/drag/DragVIProvider;->duration:J

    return-wide v0
.end method

.method public getFromValueF()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/drag/DragVIProvider;->fromValueF:F

    return p0
.end method

.method public getInterpolator()Landroid/view/animation/PathInterpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragVIProvider;->interpolator:Landroid/view/animation/PathInterpolator;

    return-object p0
.end method

.method public getStartDelay()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/ui/common/drag/DragVIProvider;->startDelay:J

    return-wide v0
.end method

.method public getToValueF()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/drag/DragVIProvider;->toValueF:F

    return p0
.end method
