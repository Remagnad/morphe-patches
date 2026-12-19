.class final Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager$Companion;

.field private static final applierMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Lmm/f;",
            ">;"
        }
    .end annotation
.end field

.field private static final leashControllerMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Lcom/honeyspace/gesture/recentsanimation/LeashController;",
            ">;"
        }
    .end annotation
.end field

.field private static final leashInfoMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Lcom/honeyspace/gesture/recentsanimation/LeashInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager;->Companion:Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager$Companion;

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager;->leashInfoMap:Ljava/util/Map;

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager;->leashControllerMap:Ljava/util/Map;

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager;->applierMap:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final clear()V
    .locals 0

    .line 4
    sget-object p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager;->leashInfoMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    .line 5
    sget-object p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager;->leashControllerMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    .line 6
    sget-object p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager;->applierMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public final clear(Landroid/view/RemoteAnimationTarget;)V
    .locals 0

    const-string p0, "target"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    sget-object p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager;->leashInfoMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    sget-object p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager;->leashControllerMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3
    sget-object p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager;->applierMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final getLeashController(Landroid/view/RemoteAnimationTarget;)Lcom/honeyspace/gesture/recentsanimation/LeashController;
    .locals 2

    const-string v0, "target"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager;->leashControllerMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    new-instance v1, Lcom/honeyspace/gesture/recentsanimation/LeashController;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager;->getLeashInfo(Landroid/view/RemoteAnimationTarget;)Lcom/honeyspace/gesture/recentsanimation/LeashInfo;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/honeyspace/gesture/recentsanimation/LeashController;-><init>(Lcom/honeyspace/gesture/recentsanimation/LeashInfo;)V

    new-instance p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager$getLeashController$1$1$1;

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager$getLeashController$1$1$1;-><init>(Landroid/view/RemoteAnimationTarget;)V

    invoke-virtual {v1, p0}, Lcom/honeyspace/gesture/recentsanimation/LeashController;->repeatOnUpdate(Lum/c;)V

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    check-cast v1, Lcom/honeyspace/gesture/recentsanimation/LeashController;

    return-object v1
.end method

.method public final getLeashInfo(Landroid/view/RemoteAnimationTarget;)Lcom/honeyspace/gesture/recentsanimation/LeashInfo;
    .locals 4

    const-string p0, "target"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager;->leashInfoMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    new-instance v0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;

    new-instance v1, Landroid/graphics/Point;

    iget-object v2, p1, Landroid/view/RemoteAnimationTarget;->localBounds:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    iget-object v3, p1, Landroid/view/RemoteAnimationTarget;->localBounds:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/graphics/Point;-><init>(II)V

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;-><init>(Landroid/graphics/Point;)V

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    check-cast v0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;

    return-object v0
.end method

.method public final getSurfaceTransactionApplier(Landroid/view/RemoteAnimationTarget;)Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;
    .locals 1

    const-string p0, "target"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager;->applierMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lmm/f;

    const/4 p1, 0x0

    if-eqz p0, :cond_2

    iget-object v0, p0, Lmm/f;->e:Ljava/lang/Object;

    check-cast v0, Landroid/view/View;

    iget-object p0, p0, Lmm/f;->h:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;

    invoke-static {v0}, Lcom/honeyspace/gesture/recentsanimation/LeashControllerKtKt;->getValidSurfaceControl(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    return-object p1

    :cond_0
    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    move-object p1, p0

    :cond_2
    :goto_0
    return-object p1
.end method

.method public final putLeashInfo(Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/gesture/recentsanimation/LeashInfo;)V
    .locals 0

    const-string p0, "target"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "info"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager;->leashInfoMap:Ljava/util/Map;

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final setTargetView(Landroid/view/RemoteAnimationTarget;Landroid/view/View;)V
    .locals 2

    const-string p0, "target"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager;->applierMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmm/f;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lmm/f;->e:Ljava/lang/Object;

    check-cast v0, Landroid/view/View;

    invoke-static {v0, p2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-eqz p2, :cond_1

    new-instance v0, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;

    invoke-direct {v0, p2}, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;-><init>(Landroid/view/View;)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    new-instance v1, Lmm/f;

    invoke-direct {v1, p2, v0}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {p0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
