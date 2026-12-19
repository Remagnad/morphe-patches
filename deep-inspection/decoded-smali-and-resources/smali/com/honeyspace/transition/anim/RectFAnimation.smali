.class public final Lcom/honeyspace/transition/anim/RectFAnimation;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/transition/anim/RectFAnimation$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/transition/anim/RectFAnimation$Companion;

.field private static final STIFFNESS_DEFAULT_STRANGTH:F

.field private static final STIFFNESS_FAST_STRANGTH:F


# instance fields
.field private final childrenAnim:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/dynamicanimation/animation/q;",
            ">;"
        }
    .end annotation
.end field

.field private final endListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lum/a;",
            ">;"
        }
    .end annotation
.end field

.field private isFrameStarted:Z

.field private final pendingRectF:Landroid/graphics/RectF;

.field private final rectBottomAnim:Landroidx/dynamicanimation/animation/q;

.field private final rectLeftAnim:Landroidx/dynamicanimation/animation/q;

.field private final rectRightAnim:Landroidx/dynamicanimation/animation/q;

.field private final rectTopAnim:Landroidx/dynamicanimation/animation/q;

.field private remainUpdateCount:I

.field private final tag:Ljava/lang/String;

.field private traceId:I

.field private final traceTag:Ljava/lang/String;

.field private final updateListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lum/c;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/transition/anim/RectFAnimation$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/transition/anim/RectFAnimation$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/transition/anim/RectFAnimation;->Companion:Lcom/honeyspace/transition/anim/RectFAnimation$Companion;

    const v0, 0x461c4000    # 10000.0f

    sput v0, Lcom/honeyspace/transition/anim/RectFAnimation;->STIFFNESS_DEFAULT_STRANGTH:F

    const/high16 v1, 0x41200000    # 10.0f

    mul-float/2addr v0, v1

    sput v0, Lcom/honeyspace/transition/anim/RectFAnimation;->STIFFNESS_FAST_STRANGTH:F

    return-void
.end method

.method public constructor <init>(Landroid/graphics/RectF;)V
    .locals 9

    const-string v0, "rectF"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "RectFAnimation"

    iput-object v0, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->tag:Ljava/lang/String;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->pendingRectF:Landroid/graphics/RectF;

    new-instance v0, Landroidx/dynamicanimation/animation/q;

    new-instance v1, Lcom/honeyspace/transition/anim/RectFAnimation$special$$inlined$springAnimation$1;

    const-string v2, "rectLeft"

    invoke-direct {v1, v2, p0}, Lcom/honeyspace/transition/anim/RectFAnimation$special$$inlined$springAnimation$1;-><init>(Ljava/lang/String;Lcom/honeyspace/transition/anim/RectFAnimation;)V

    invoke-direct {v0, p1, v1}, Landroidx/dynamicanimation/animation/q;-><init>(Ljava/lang/Object;Landroidx/dynamicanimation/animation/o;)V

    iget v1, p1, Landroid/graphics/RectF;->left:F

    new-instance v2, Landroidx/dynamicanimation/animation/r;

    invoke-direct {v2, v1}, Landroidx/dynamicanimation/animation/r;-><init>(F)V

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v2, v1}, Landroidx/dynamicanimation/animation/r;->a(F)V

    sget-object v3, Lcom/honeyspace/transition/anim/RectFAnimation;->Companion:Lcom/honeyspace/transition/anim/RectFAnimation$Companion;

    invoke-virtual {v3}, Lcom/honeyspace/transition/anim/RectFAnimation$Companion;->getSTIFFNESS_DEFAULT_STRANGTH()F

    move-result v4

    invoke-virtual {v2, v4}, Landroidx/dynamicanimation/animation/r;->b(F)V

    iput-object v2, v0, Landroidx/dynamicanimation/animation/q;->s:Landroidx/dynamicanimation/animation/r;

    const/4 v2, 0x0

    iput v2, v0, Landroidx/dynamicanimation/animation/k;->a:F

    new-instance v4, Lcom/honeyspace/transition/anim/RectFAnimation$special$$inlined$springAnimation$2;

    invoke-direct {v4, p0}, Lcom/honeyspace/transition/anim/RectFAnimation$special$$inlined$springAnimation$2;-><init>(Lcom/honeyspace/transition/anim/RectFAnimation;)V

    invoke-virtual {v0, v4}, Landroidx/dynamicanimation/animation/k;->a(Landroidx/dynamicanimation/animation/h;)V

    iput-object v0, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->rectLeftAnim:Landroidx/dynamicanimation/animation/q;

    new-instance v4, Landroidx/dynamicanimation/animation/q;

    new-instance v5, Lcom/honeyspace/transition/anim/RectFAnimation$special$$inlined$springAnimation$3;

    const-string v6, "rectTop"

    invoke-direct {v5, v6, p0}, Lcom/honeyspace/transition/anim/RectFAnimation$special$$inlined$springAnimation$3;-><init>(Ljava/lang/String;Lcom/honeyspace/transition/anim/RectFAnimation;)V

    invoke-direct {v4, p1, v5}, Landroidx/dynamicanimation/animation/q;-><init>(Ljava/lang/Object;Landroidx/dynamicanimation/animation/o;)V

    iget v5, p1, Landroid/graphics/RectF;->top:F

    new-instance v6, Landroidx/dynamicanimation/animation/r;

    invoke-direct {v6, v5}, Landroidx/dynamicanimation/animation/r;-><init>(F)V

    invoke-virtual {v6, v1}, Landroidx/dynamicanimation/animation/r;->a(F)V

    invoke-virtual {v3}, Lcom/honeyspace/transition/anim/RectFAnimation$Companion;->getSTIFFNESS_DEFAULT_STRANGTH()F

    move-result v5

    invoke-virtual {v6, v5}, Landroidx/dynamicanimation/animation/r;->b(F)V

    iput-object v6, v4, Landroidx/dynamicanimation/animation/q;->s:Landroidx/dynamicanimation/animation/r;

    iput v2, v4, Landroidx/dynamicanimation/animation/k;->a:F

    new-instance v5, Lcom/honeyspace/transition/anim/RectFAnimation$special$$inlined$springAnimation$4;

    invoke-direct {v5, p0}, Lcom/honeyspace/transition/anim/RectFAnimation$special$$inlined$springAnimation$4;-><init>(Lcom/honeyspace/transition/anim/RectFAnimation;)V

    invoke-virtual {v4, v5}, Landroidx/dynamicanimation/animation/k;->a(Landroidx/dynamicanimation/animation/h;)V

    iput-object v4, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->rectTopAnim:Landroidx/dynamicanimation/animation/q;

    new-instance v5, Landroidx/dynamicanimation/animation/q;

    new-instance v6, Lcom/honeyspace/transition/anim/RectFAnimation$special$$inlined$springAnimation$5;

    const-string v7, "rectRight"

    invoke-direct {v6, v7, p0}, Lcom/honeyspace/transition/anim/RectFAnimation$special$$inlined$springAnimation$5;-><init>(Ljava/lang/String;Lcom/honeyspace/transition/anim/RectFAnimation;)V

    invoke-direct {v5, p1, v6}, Landroidx/dynamicanimation/animation/q;-><init>(Ljava/lang/Object;Landroidx/dynamicanimation/animation/o;)V

    iget v6, p1, Landroid/graphics/RectF;->right:F

    new-instance v7, Landroidx/dynamicanimation/animation/r;

    invoke-direct {v7, v6}, Landroidx/dynamicanimation/animation/r;-><init>(F)V

    invoke-virtual {v7, v1}, Landroidx/dynamicanimation/animation/r;->a(F)V

    invoke-virtual {v3}, Lcom/honeyspace/transition/anim/RectFAnimation$Companion;->getSTIFFNESS_DEFAULT_STRANGTH()F

    move-result v6

    invoke-virtual {v7, v6}, Landroidx/dynamicanimation/animation/r;->b(F)V

    iput-object v7, v5, Landroidx/dynamicanimation/animation/q;->s:Landroidx/dynamicanimation/animation/r;

    iput v2, v5, Landroidx/dynamicanimation/animation/k;->a:F

    new-instance v6, Lcom/honeyspace/transition/anim/RectFAnimation$special$$inlined$springAnimation$6;

    invoke-direct {v6, p0}, Lcom/honeyspace/transition/anim/RectFAnimation$special$$inlined$springAnimation$6;-><init>(Lcom/honeyspace/transition/anim/RectFAnimation;)V

    invoke-virtual {v5, v6}, Landroidx/dynamicanimation/animation/k;->a(Landroidx/dynamicanimation/animation/h;)V

    iput-object v5, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->rectRightAnim:Landroidx/dynamicanimation/animation/q;

    new-instance v6, Landroidx/dynamicanimation/animation/q;

    new-instance v7, Lcom/honeyspace/transition/anim/RectFAnimation$special$$inlined$springAnimation$7;

    const-string v8, "rectBottom"

    invoke-direct {v7, v8, p0}, Lcom/honeyspace/transition/anim/RectFAnimation$special$$inlined$springAnimation$7;-><init>(Ljava/lang/String;Lcom/honeyspace/transition/anim/RectFAnimation;)V

    invoke-direct {v6, p1, v7}, Landroidx/dynamicanimation/animation/q;-><init>(Ljava/lang/Object;Landroidx/dynamicanimation/animation/o;)V

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    new-instance v7, Landroidx/dynamicanimation/animation/r;

    invoke-direct {v7, p1}, Landroidx/dynamicanimation/animation/r;-><init>(F)V

    invoke-virtual {v7, v1}, Landroidx/dynamicanimation/animation/r;->a(F)V

    invoke-virtual {v3}, Lcom/honeyspace/transition/anim/RectFAnimation$Companion;->getSTIFFNESS_DEFAULT_STRANGTH()F

    move-result p1

    invoke-virtual {v7, p1}, Landroidx/dynamicanimation/animation/r;->b(F)V

    iput-object v7, v6, Landroidx/dynamicanimation/animation/q;->s:Landroidx/dynamicanimation/animation/r;

    iput v2, v6, Landroidx/dynamicanimation/animation/k;->a:F

    new-instance p1, Lcom/honeyspace/transition/anim/RectFAnimation$special$$inlined$springAnimation$8;

    invoke-direct {p1, p0}, Lcom/honeyspace/transition/anim/RectFAnimation$special$$inlined$springAnimation$8;-><init>(Lcom/honeyspace/transition/anim/RectFAnimation;)V

    invoke-virtual {v6, p1}, Landroidx/dynamicanimation/animation/k;->a(Landroidx/dynamicanimation/animation/h;)V

    iput-object v6, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->rectBottomAnim:Landroidx/dynamicanimation/animation/q;

    const/4 p1, 0x4

    new-array p1, p1, [Landroidx/dynamicanimation/animation/q;

    const/4 v1, 0x0

    aput-object v0, p1, v1

    const/4 v0, 0x1

    aput-object v4, p1, v0

    const/4 v0, 0x2

    aput-object v5, p1, v0

    const/4 v0, 0x3

    aput-object v6, p1, v0

    invoke-static {p1}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->childrenAnim:Ljava/util/List;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->updateListeners:Ljava/util/List;

    const-string p1, "animator:rectfanimation"

    iput-object p1, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->traceTag:Ljava/lang/String;

    const/4 p1, -0x1

    iput p1, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->traceId:I

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p1}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->endListeners:Ljava/util/List;

    return-void
.end method

.method public static final synthetic access$getSTIFFNESS_DEFAULT_STRANGTH$cp()F
    .locals 1

    sget v0, Lcom/honeyspace/transition/anim/RectFAnimation;->STIFFNESS_DEFAULT_STRANGTH:F

    return v0
.end method

.method public static final synthetic access$getSTIFFNESS_FAST_STRANGTH$cp()F
    .locals 1

    sget v0, Lcom/honeyspace/transition/anim/RectFAnimation;->STIFFNESS_FAST_STRANGTH:F

    return v0
.end method

.method public static final synthetic access$maybeEnd(Lcom/honeyspace/transition/anim/RectFAnimation;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/transition/anim/RectFAnimation;->maybeEnd()V

    return-void
.end method

.method public static final synthetic access$onUpdate(Lcom/honeyspace/transition/anim/RectFAnimation;Landroid/graphics/RectF;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/transition/anim/RectFAnimation;->onUpdate(Landroid/graphics/RectF;)V

    return-void
.end method

.method private final getRunningCount()I
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->childrenAnim:Ljava/util/List;

    instance-of v0, p0, Ljava/util/Collection;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/dynamicanimation/animation/q;

    iget-boolean v0, v0, Landroidx/dynamicanimation/animation/k;->f:Z

    if-eqz v0, :cond_1

    add-int/lit8 v1, v1, 0x1

    if-ltz v1, :cond_2

    goto :goto_0

    :cond_2
    invoke-static {}, Luh/a;->j0()V

    const/4 p0, 0x0

    throw p0

    :cond_3
    :goto_1
    return v1
.end method

.method private final hash(Ljava/util/List;)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/dynamicanimation/animation/q;",
            ">;)I"
        }
    .end annotation

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    iget-object p0, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->childrenAnim:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p0, v1}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/dynamicanimation/animation/q;

    iget-object v1, v1, Landroidx/dynamicanimation/animation/q;->s:Landroidx/dynamicanimation/animation/r;

    iget-wide v1, v1, Landroidx/dynamicanimation/animation/r;->i:D

    double-to-float v1, v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    invoke-static {v0}, Lnm/m;->U0(Ljava/util/ArrayList;)[F

    move-result-object p0

    const/4 v0, 0x0

    aput-object p0, p1, v0

    invoke-static {p1}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method private final isEnded()Z
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->childrenAnim:Ljava/util/List;

    instance-of v0, p0, Ljava/util/Collection;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/dynamicanimation/animation/q;

    iget-boolean v0, v0, Landroidx/dynamicanimation/animation/k;->f:Z

    xor-int/2addr v0, v1

    if-nez v0, :cond_1

    const/4 v1, 0x0

    :cond_2
    :goto_0
    return v1
.end method

.method private final maybeEnd()V
    .locals 2

    invoke-direct {p0}, Lcom/honeyspace/transition/anim/RectFAnimation;->isEnded()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->traceTag:Ljava/lang/String;

    iget v1, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->traceId:I

    invoke-static {v0, v1}, Landroid/os/Trace;->endAsyncSection(Ljava/lang/String;I)V

    const-string v0, "animation ended"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->endListeners:Ljava/util/List;

    const-string v1, "endListeners"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lum/a;

    invoke-interface {v1}, Lum/a;->invoke()Ljava/lang/Object;

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/transition/anim/RectFAnimation;->clearEndListener()V

    :cond_1
    return-void
.end method

.method private final onUpdate(Landroid/graphics/RectF;)V
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->pendingRectF:Landroid/graphics/RectF;

    invoke-virtual {v0, p1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    invoke-direct {p0}, Lcom/honeyspace/transition/anim/RectFAnimation;->updateRemainUpdateCount()V

    invoke-direct {p0}, Lcom/honeyspace/transition/anim/RectFAnimation;->onUpdateInternal()V

    return-void
.end method

.method private final onUpdateInternal()V
    .locals 3

    iget v0, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->remainUpdateCount:I

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->updateListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lum/c;

    iget-object v2, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->pendingRectF:Landroid/graphics/RectF;

    invoke-interface {v1, v2}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->isFrameStarted:Z

    :cond_1
    return-void
.end method

.method public static springAnimation$default(Lcom/honeyspace/transition/anim/RectFAnimation;Ljava/lang/String;Ljava/lang/Object;Lum/c;Lum/e;Lum/c;Lum/a;ILjava/lang/Object;)Landroidx/dynamicanimation/animation/q;
    .locals 0

    and-int/lit8 p0, p7, 0x20

    if-eqz p0, :cond_0

    sget-object p6, Lcom/honeyspace/transition/anim/RectFAnimation$springAnimation$1;->INSTANCE:Lcom/honeyspace/transition/anim/RectFAnimation$springAnimation$1;

    :cond_0
    const-string p0, "name"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "getter"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "setter"

    invoke-static {p4, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "onUpdate"

    invoke-static {p5, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "onEnd"

    invoke-static {p6, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Lgi/k;->Y()V

    const/4 p0, 0x0

    throw p0
.end method

.method private final updateRemainUpdateCount()V
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->isFrameStarted:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->isFrameStarted:Z

    invoke-direct {p0}, Lcom/honeyspace/transition/anim/RectFAnimation;->getRunningCount()I

    move-result v0

    iput v0, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->remainUpdateCount:I

    :cond_0
    iget v0, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->remainUpdateCount:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->remainUpdateCount:I

    return-void
.end method


# virtual methods
.method public final addEndListener(Lum/a;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation

    const-string v0, "onEnd"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->endListeners:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final addUpdateListener(Lum/c;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/c;",
            ")V"
        }
    .end annotation

    const-string v0, "function"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->updateListeners:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final animateToFinalPosition(Landroid/graphics/RectF;)V
    .locals 2

    const-string v0, "finalPosition"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "animateToFinalPosition "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/transition/anim/RectFAnimation;->isEnded()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->childrenAnim:Ljava/util/List;

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/anim/RectFAnimation;->hash(Ljava/util/List;)I

    move-result v0

    iput v0, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->traceId:I

    iget-object v1, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->traceTag:Ljava/lang/String;

    invoke-static {v1, v0}, Landroid/os/Trace;->beginAsyncSection(Ljava/lang/String;I)V

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->rectLeftAnim:Landroidx/dynamicanimation/animation/q;

    iget v1, p1, Landroid/graphics/RectF;->left:F

    invoke-virtual {v0, v1}, Landroidx/dynamicanimation/animation/q;->k(F)V

    iget-object v0, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->rectTopAnim:Landroidx/dynamicanimation/animation/q;

    iget v1, p1, Landroid/graphics/RectF;->top:F

    invoke-virtual {v0, v1}, Landroidx/dynamicanimation/animation/q;->k(F)V

    iget-object v0, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->rectRightAnim:Landroidx/dynamicanimation/animation/q;

    iget v1, p1, Landroid/graphics/RectF;->right:F

    invoke-virtual {v0, v1}, Landroidx/dynamicanimation/animation/q;->k(F)V

    iget-object p0, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->rectBottomAnim:Landroidx/dynamicanimation/animation/q;

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p0, p1}, Landroidx/dynamicanimation/animation/q;->k(F)V

    return-void
.end method

.method public final animationSpeed(Z)V
    .locals 1

    if-eqz p1, :cond_0

    sget p1, Lcom/honeyspace/transition/anim/RectFAnimation;->STIFFNESS_FAST_STRANGTH:F

    goto :goto_0

    :cond_0
    sget p1, Lcom/honeyspace/transition/anim/RectFAnimation;->STIFFNESS_DEFAULT_STRANGTH:F

    :goto_0
    iget-object v0, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->rectLeftAnim:Landroidx/dynamicanimation/animation/q;

    iget-object v0, v0, Landroidx/dynamicanimation/animation/q;->s:Landroidx/dynamicanimation/animation/r;

    invoke-virtual {v0, p1}, Landroidx/dynamicanimation/animation/r;->b(F)V

    iget-object v0, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->rectTopAnim:Landroidx/dynamicanimation/animation/q;

    iget-object v0, v0, Landroidx/dynamicanimation/animation/q;->s:Landroidx/dynamicanimation/animation/r;

    invoke-virtual {v0, p1}, Landroidx/dynamicanimation/animation/r;->b(F)V

    iget-object v0, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->rectRightAnim:Landroidx/dynamicanimation/animation/q;

    iget-object v0, v0, Landroidx/dynamicanimation/animation/q;->s:Landroidx/dynamicanimation/animation/r;

    invoke-virtual {v0, p1}, Landroidx/dynamicanimation/animation/r;->b(F)V

    iget-object p0, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->rectBottomAnim:Landroidx/dynamicanimation/animation/q;

    iget-object p0, p0, Landroidx/dynamicanimation/animation/q;->s:Landroidx/dynamicanimation/animation/r;

    invoke-virtual {p0, p1}, Landroidx/dynamicanimation/animation/r;->b(F)V

    return-void
.end method

.method public final clearEndListener()V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->endListeners:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final isRunning()Z
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->childrenAnim:Ljava/util/List;

    instance-of v0, p0, Ljava/util/Collection;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/dynamicanimation/animation/q;

    iget-boolean v0, v0, Landroidx/dynamicanimation/animation/k;->f:Z

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    :cond_2
    :goto_0
    return v1
.end method

.method public final skipToEnd()V
    .locals 1

    const-string v0, "skipToEnd"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/transition/anim/RectFAnimation;->childrenAnim:Ljava/util/List;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/dynamicanimation/animation/q;

    invoke-virtual {v0}, Landroidx/dynamicanimation/animation/q;->l()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final springAnimation(Ljava/lang/String;Ljava/lang/Object;Lum/c;Lum/e;Lum/c;Lum/a;)Landroidx/dynamicanimation/animation/q;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "TT;",
            "Lum/c;",
            "Lum/e;",
            "Lum/c;",
            "Lum/a;",
            ")",
            "Landroidx/dynamicanimation/animation/q;"
        }
    .end annotation

    const-string p0, "name"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "getter"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "setter"

    invoke-static {p4, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "onUpdate"

    invoke-static {p5, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "onEnd"

    invoke-static {p6, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Lgi/k;->Y()V

    const/4 p0, 0x0

    throw p0
.end method
