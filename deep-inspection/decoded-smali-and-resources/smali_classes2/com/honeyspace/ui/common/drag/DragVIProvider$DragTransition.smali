.class public final Lcom/honeyspace/ui/common/drag/DragVIProvider$DragTransition;
.super Lcom/honeyspace/ui/common/drag/DragVIProvider;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/drag/DragVIProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DragTransition"
.end annotation


# static fields
.field public static final INSTANCE:Lcom/honeyspace/ui/common/drag/DragVIProvider$DragTransition;

.field private static final duration:J

.field private static final interpolator:Landroid/view/animation/PathInterpolator;


# direct methods
.method public static constructor <clinit>()V
    .locals 5

    new-instance v0, Lcom/honeyspace/ui/common/drag/DragVIProvider$DragTransition;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/drag/DragVIProvider$DragTransition;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/drag/DragVIProvider$DragTransition;->INSTANCE:Lcom/honeyspace/ui/common/drag/DragVIProvider$DragTransition;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3f2b851f    # 0.67f

    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3f23d70a    # 0.64f

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lcom/honeyspace/ui/common/drag/DragVIProvider$DragTransition;->interpolator:Landroid/view/animation/PathInterpolator;

    const-wide/16 v0, 0x13d

    sput-wide v0, Lcom/honeyspace/ui/common/drag/DragVIProvider$DragTransition;->duration:J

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

    sget-wide v0, Lcom/honeyspace/ui/common/drag/DragVIProvider$DragTransition;->duration:J

    return-wide v0
.end method

.method public getInterpolator()Landroid/view/animation/PathInterpolator;
    .locals 0

    sget-object p0, Lcom/honeyspace/ui/common/drag/DragVIProvider$DragTransition;->interpolator:Landroid/view/animation/PathInterpolator;

    return-object p0
.end method
