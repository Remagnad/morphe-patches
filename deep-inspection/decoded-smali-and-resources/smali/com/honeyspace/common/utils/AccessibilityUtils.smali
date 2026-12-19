.class public final Lcom/honeyspace/common/utils/AccessibilityUtils;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation runtime Ljavax/inject/Singleton;
.end annotation


# instance fields
.field private final accessibilityManager:Landroid/view/accessibility/AccessibilityManager;

.field private moveFrom:Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

.field private moveModeMap:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Lcom/honeyspace/sdk/source/entity/MoveItemFrom;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-direct {p0, p1}, Lcom/honeyspace/common/utils/AccessibilityUtils;->getSystemService(Landroid/content/Context;)Landroid/view/accessibility/AccessibilityManager;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/common/utils/AccessibilityUtils;->accessibilityManager:Landroid/view/accessibility/AccessibilityManager;

    new-instance p1, Landroid/util/ArrayMap;

    invoke-direct {p1}, Landroid/util/ArrayMap;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/common/utils/AccessibilityUtils;->moveModeMap:Landroid/util/ArrayMap;

    sget-object p1, Lcom/honeyspace/sdk/source/entity/MoveItemFrom;->NONE:Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    iput-object p1, p0, Lcom/honeyspace/common/utils/AccessibilityUtils;->moveFrom:Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    return-void
.end method

.method private final getSystemService(Landroid/content/Context;)Landroid/view/accessibility/AccessibilityManager;
    .locals 0

    const-string p0, "accessibility"

    invoke-virtual {p1, p0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string p1, "null cannot be cast to non-null type android.view.accessibility.AccessibilityManager"

    invoke-static {p0, p1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/view/accessibility/AccessibilityManager;

    return-object p0
.end method


# virtual methods
.method public final forceAnnounce(Landroid/view/View;Ljava/lang/CharSequence;)V
    .locals 1

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "text"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isScreenReaderEnabled()Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->isShown()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {p1, p2}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    const/4 p0, 0x4

    invoke-virtual {p1, p0}, Landroid/view/View;->sendAccessibilityEvent(I)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Need shown view to announce by view selected event"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_0
    return-void
.end method

.method public final getMoveFrom()Lcom/honeyspace/sdk/source/entity/MoveItemFrom;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/AccessibilityUtils;->moveFrom:Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    return-object p0
.end method

.method public final getMoveModeMap()Landroid/util/ArrayMap;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/ArrayMap<",
            "Lcom/honeyspace/sdk/source/entity/MoveItemFrom;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/common/utils/AccessibilityUtils;->moveModeMap:Landroid/util/ArrayMap;

    return-object p0
.end method

.method public final isAccessibilityEnabled()Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/AccessibilityUtils;->accessibilityManager:Landroid/view/accessibility/AccessibilityManager;

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result p0

    return p0
.end method

.method public final isMoveMode()Z
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/common/utils/AccessibilityUtils;->moveModeMap:Landroid/util/ArrayMap;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "it.value"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public final isScreenReaderEnabled()Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/AccessibilityUtils;->accessibilityManager:Landroid/view/accessibility/AccessibilityManager;

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityManager;->semIsScreenReaderEnabled()Z

    move-result p0

    return p0
.end method

.method public final setMoveFrom(Lcom/honeyspace/sdk/source/entity/MoveItemFrom;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/common/utils/AccessibilityUtils;->moveFrom:Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    return-void
.end method

.method public final setMoveMode(ZLcom/honeyspace/sdk/source/entity/MoveItemFrom;)V
    .locals 2

    const-string v0, "from"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isMoveMode()Z

    move-result v0

    if-nez v0, :cond_0

    iput-object p2, p0, Lcom/honeyspace/common/utils/AccessibilityUtils;->moveFrom:Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    :cond_0
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/common/utils/AccessibilityUtils;->moveModeMap:Landroid/util/ArrayMap;

    invoke-interface {v1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-nez p1, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isMoveMode()Z

    move-result p1

    if-nez p1, :cond_1

    sget-object p1, Lcom/honeyspace/sdk/source/entity/MoveItemFrom;->NONE:Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    iput-object p1, p0, Lcom/honeyspace/common/utils/AccessibilityUtils;->moveFrom:Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    :cond_1
    return-void
.end method

.method public final setMoveModeMap(Landroid/util/ArrayMap;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/ArrayMap<",
            "Lcom/honeyspace/sdk/source/entity/MoveItemFrom;",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/common/utils/AccessibilityUtils;->moveModeMap:Landroid/util/ArrayMap;

    return-void
.end method
