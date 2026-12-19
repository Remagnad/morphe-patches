.class public final Lcom/honeyspace/ui/common/drag/DragVIProvider$DragScaleUp;
.super Lcom/honeyspace/ui/common/drag/DragVIProvider;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/drag/DragVIProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DragScaleUp"
.end annotation


# static fields
.field public static final INSTANCE:Lcom/honeyspace/ui/common/drag/DragVIProvider$DragScaleUp;

.field private static final duration:J

.field private static final fromValueF:F

.field private static final interpolator:Landroid/view/animation/PathInterpolator;

.field private static final toValueF:F


# direct methods
.method public static constructor <clinit>()V
    .locals 5

    new-instance v0, Lcom/honeyspace/ui/common/drag/DragVIProvider$DragScaleUp;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/drag/DragVIProvider$DragScaleUp;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/drag/DragVIProvider$DragScaleUp;->INSTANCE:Lcom/honeyspace/ui/common/drag/DragVIProvider$DragScaleUp;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3e23d70a    # 0.16f

    const/4 v2, 0x0

    const v3, 0x3ecccccd    # 0.4f

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lcom/honeyspace/ui/common/drag/DragVIProvider$DragScaleUp;->interpolator:Landroid/view/animation/PathInterpolator;

    const-wide/16 v0, 0xb7

    sput-wide v0, Lcom/honeyspace/ui/common/drag/DragVIProvider$DragScaleUp;->duration:J

    const v0, 0x3f4ccccd    # 0.8f

    sput v0, Lcom/honeyspace/ui/common/drag/DragVIProvider$DragScaleUp;->fromValueF:F

    sput v4, Lcom/honeyspace/ui/common/drag/DragVIProvider$DragScaleUp;->toValueF:F

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/drag/DragVIProvider;-><init>(Lkotlin/jvm/internal/f;)V

    return-void
.end method


# virtual methods
.method public getDuration()J
    .locals 2

    sget-wide v0, Lcom/honeyspace/ui/common/drag/DragVIProvider$DragScaleUp;->duration:J

    return-wide v0
.end method

.method public getFromValueF()F
    .locals 0

    sget p0, Lcom/honeyspace/ui/common/drag/DragVIProvider$DragScaleUp;->fromValueF:F

    return p0
.end method

.method public getInterpolator()Landroid/view/animation/PathInterpolator;
    .locals 0

    sget-object p0, Lcom/honeyspace/ui/common/drag/DragVIProvider$DragScaleUp;->interpolator:Landroid/view/animation/PathInterpolator;

    return-object p0
.end method

.method public getToValueF()F
    .locals 0

    sget p0, Lcom/honeyspace/ui/common/drag/DragVIProvider$DragScaleUp;->toValueF:F

    return p0
.end method
