.class public final Lcom/honeyspace/gesture/recentsanimation/LeashController;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field static final synthetic $$delegatedProperties:[Lbn/o;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lbn/o;"
        }
    .end annotation
.end field


# instance fields
.field private final _leashInfo$delegate:Lxm/d;

.field private final croppedInsetAnim:Lcom/honeyspace/transition/anim/RectFAnimation;

.field private final drawPositionAnim:Lcom/honeyspace/transition/anim/RectFAnimation;

.field private final radiusAnim:Landroidx/dynamicanimation/animation/q;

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
    .locals 5

    const/4 v0, 0x1

    new-array v0, v0, [Lbn/o;

    new-instance v1, Lkotlin/jvm/internal/m;

    const-class v2, Lcom/honeyspace/gesture/recentsanimation/LeashController;

    const-string v3, "_leashInfo"

    const-string v4, "get_leashInfo()Lcom/honeyspace/gesture/recentsanimation/LeashInfo;"

    invoke-direct {v1, v2, v3, v4}, Lkotlin/jvm/internal/m;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    sget-object v2, Lkotlin/jvm/internal/a0;->a:Lkotlin/jvm/internal/b0;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sput-object v0, Lcom/honeyspace/gesture/recentsanimation/LeashController;->$$delegatedProperties:[Lbn/o;

    return-void
.end method

.method public constructor <init>(Lcom/honeyspace/gesture/recentsanimation/LeashInfo;)V
    .locals 3

    const-string v0, "leashInfo"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/honeyspace/gesture/recentsanimation/LeashController$special$$inlined$observable$1;

    invoke-direct {v0, p1, p0}, Lcom/honeyspace/gesture/recentsanimation/LeashController$special$$inlined$observable$1;-><init>(Ljava/lang/Object;Lcom/honeyspace/gesture/recentsanimation/LeashController;)V

    iput-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashController;->_leashInfo$delegate:Lxm/d;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/LeashController;->updateListeners:Ljava/util/List;

    new-instance p1, Lcom/honeyspace/transition/anim/RectFAnimation;

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/LeashController;->get_leashInfo()Lcom/honeyspace/gesture/recentsanimation/LeashInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->getDrawPosition()Landroid/graphics/RectF;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/honeyspace/transition/anim/RectFAnimation;-><init>(Landroid/graphics/RectF;)V

    new-instance v0, Lcom/honeyspace/gesture/recentsanimation/LeashController$drawPositionAnim$1$1;

    invoke-direct {v0, p0}, Lcom/honeyspace/gesture/recentsanimation/LeashController$drawPositionAnim$1$1;-><init>(Lcom/honeyspace/gesture/recentsanimation/LeashController;)V

    invoke-virtual {p1, v0}, Lcom/honeyspace/transition/anim/RectFAnimation;->addUpdateListener(Lum/c;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/LeashController;->drawPositionAnim:Lcom/honeyspace/transition/anim/RectFAnimation;

    new-instance p1, Lcom/honeyspace/transition/anim/RectFAnimation;

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/LeashController;->get_leashInfo()Lcom/honeyspace/gesture/recentsanimation/LeashInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->getCroppedInset()Landroid/graphics/RectF;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/honeyspace/transition/anim/RectFAnimation;-><init>(Landroid/graphics/RectF;)V

    new-instance v0, Lcom/honeyspace/gesture/recentsanimation/LeashController$croppedInsetAnim$1$1;

    invoke-direct {v0, p0}, Lcom/honeyspace/gesture/recentsanimation/LeashController$croppedInsetAnim$1$1;-><init>(Lcom/honeyspace/gesture/recentsanimation/LeashController;)V

    invoke-virtual {p1, v0}, Lcom/honeyspace/transition/anim/RectFAnimation;->addUpdateListener(Lum/c;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/LeashController;->croppedInsetAnim:Lcom/honeyspace/transition/anim/RectFAnimation;

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/LeashController;->get_leashInfo()Lcom/honeyspace/gesture/recentsanimation/LeashInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->getCornerRadius()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    new-instance v0, Landroidx/dynamicanimation/animation/q;

    new-instance v1, Lcom/honeyspace/gesture/recentsanimation/LeashController$special$$inlined$springAnimation$1;

    const-string v2, "radius"

    invoke-direct {v1, v2, p0, p0, p0}, Lcom/honeyspace/gesture/recentsanimation/LeashController$special$$inlined$springAnimation$1;-><init>(Ljava/lang/String;Lcom/honeyspace/gesture/recentsanimation/LeashController;Lcom/honeyspace/gesture/recentsanimation/LeashController;Lcom/honeyspace/gesture/recentsanimation/LeashController;)V

    invoke-direct {v0, p1, v1}, Landroidx/dynamicanimation/animation/q;-><init>(Ljava/lang/Object;Landroidx/dynamicanimation/animation/o;)V

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    invoke-static {p0}, Lcom/honeyspace/gesture/recentsanimation/LeashController;->access$get_leashInfo(Lcom/honeyspace/gesture/recentsanimation/LeashController;)Lcom/honeyspace/gesture/recentsanimation/LeashInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->getCornerRadius()F

    move-result p1

    new-instance v1, Landroidx/dynamicanimation/animation/r;

    invoke-direct {v1, p1}, Landroidx/dynamicanimation/animation/r;-><init>(F)V

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {v1, p1}, Landroidx/dynamicanimation/animation/r;->a(F)V

    const p1, 0x461c4000    # 10000.0f

    invoke-virtual {v1, p1}, Landroidx/dynamicanimation/animation/r;->b(F)V

    iput-object v1, v0, Landroidx/dynamicanimation/animation/q;->s:Landroidx/dynamicanimation/animation/r;

    const/4 p1, 0x0

    iput p1, v0, Landroidx/dynamicanimation/animation/k;->a:F

    iput-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashController;->radiusAnim:Landroidx/dynamicanimation/animation/q;

    return-void
.end method

.method public static final synthetic access$getUpdateListeners$p(Lcom/honeyspace/gesture/recentsanimation/LeashController;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashController;->updateListeners:Ljava/util/List;

    return-object p0
.end method

.method public static final synthetic access$get_leashInfo(Lcom/honeyspace/gesture/recentsanimation/LeashController;)Lcom/honeyspace/gesture/recentsanimation/LeashInfo;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/LeashController;->get_leashInfo()Lcom/honeyspace/gesture/recentsanimation/LeashInfo;

    move-result-object p0

    return-object p0
.end method

.method private final get_leashInfo()Lcom/honeyspace/gesture/recentsanimation/LeashInfo;
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashController;->_leashInfo$delegate:Lxm/d;

    sget-object v1, Lcom/honeyspace/gesture/recentsanimation/LeashController;->$$delegatedProperties:[Lbn/o;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Lxm/c;->getValue(Ljava/lang/Object;Lbn/o;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;

    return-object p0
.end method

.method private final set_leashInfo(Lcom/honeyspace/gesture/recentsanimation/LeashInfo;)V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashController;->_leashInfo$delegate:Lxm/d;

    sget-object v1, Lcom/honeyspace/gesture/recentsanimation/LeashController;->$$delegatedProperties:[Lbn/o;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1, p1}, Lxm/d;->setValue(Ljava/lang/Object;Lbn/o;Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public final animateToFinalPosition(Lcom/honeyspace/gesture/recentsanimation/LeashInfo;)V
    .locals 2

    const-string v0, "finalLeashInfo"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashController;->drawPositionAnim:Lcom/honeyspace/transition/anim/RectFAnimation;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->getDrawPosition()Landroid/graphics/RectF;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/transition/anim/RectFAnimation;->animateToFinalPosition(Landroid/graphics/RectF;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashController;->croppedInsetAnim:Lcom/honeyspace/transition/anim/RectFAnimation;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->getCroppedInset()Landroid/graphics/RectF;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/transition/anim/RectFAnimation;->animateToFinalPosition(Landroid/graphics/RectF;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashController;->radiusAnim:Landroidx/dynamicanimation/animation/q;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->getCornerRadius()F

    move-result p1

    invoke-virtual {p0, p1}, Landroidx/dynamicanimation/animation/q;->k(F)V

    return-void
.end method

.method public final repeatOnUpdate(Lum/c;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/c;",
            ")V"
        }
    .end annotation

    const-string v0, "block"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashController;->updateListeners:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final updateLeashInfo(Lcom/honeyspace/gesture/recentsanimation/LeashInfo;)V
    .locals 1

    const-string v0, "info"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashController;->drawPositionAnim:Lcom/honeyspace/transition/anim/RectFAnimation;

    invoke-virtual {v0}, Lcom/honeyspace/transition/anim/RectFAnimation;->skipToEnd()V

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashController;->croppedInsetAnim:Lcom/honeyspace/transition/anim/RectFAnimation;

    invoke-virtual {v0}, Lcom/honeyspace/transition/anim/RectFAnimation;->skipToEnd()V

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashController;->radiusAnim:Landroidx/dynamicanimation/animation/q;

    invoke-virtual {v0}, Landroidx/dynamicanimation/animation/q;->l()V

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/recentsanimation/LeashController;->set_leashInfo(Lcom/honeyspace/gesture/recentsanimation/LeashInfo;)V

    return-void
.end method
