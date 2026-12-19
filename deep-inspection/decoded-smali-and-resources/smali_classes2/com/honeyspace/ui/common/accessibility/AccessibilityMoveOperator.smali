.class public abstract Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field private final accessibilityUtils:Lcom/honeyspace/common/utils/AccessibilityUtils;

.field private final cellLayout:Lcom/honeyspace/ui/common/CellLayout;

.field private final context:Landroid/content/Context;

.field public honeyExploreByTouchHelper:Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;

.field public host:Landroid/view/View;

.field private final iconView:Lcom/honeyspace/ui/common/iconview/IconView;

.field private final observer:Landroid/database/ContentObserver;

.field private final tag:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/iconview/IconView;Lcom/honeyspace/common/utils/AccessibilityUtils;Lcom/honeyspace/ui/common/CellLayout;)V
    .locals 1

    const-string v0, "iconView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "accessibilityUtils"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "cellLayout"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->iconView:Lcom/honeyspace/ui/common/iconview/IconView;

    iput-object p2, p0, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->accessibilityUtils:Lcom/honeyspace/common/utils/AccessibilityUtils;

    iput-object p3, p0, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->cellLayout:Lcom/honeyspace/ui/common/CellLayout;

    const-string p1, "AccessibilityMoveOperator"

    iput-object p1, p0, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->tag:Ljava/lang/String;

    invoke-virtual {p3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string p2, "cellLayout.context"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->context:Landroid/content/Context;

    new-instance p2, Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {p2, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance p1, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator$observer$1;

    invoke-direct {p1, p0, p2}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator$observer$1;-><init>(Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;Landroid/os/Handler;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->observer:Landroid/database/ContentObserver;

    return-void
.end method

.method public static synthetic endMoveItem$default(Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;Lcom/honeyspace/ui/common/accessibility/CustomAction$EndReason;ILjava/lang/Object;)V
    .locals 0

    if-nez p3, :cond_1

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    sget-object p1, Lcom/honeyspace/ui/common/accessibility/CustomAction$EndReason;->ETC:Lcom/honeyspace/ui/common/accessibility/CustomAction$EndReason;

    :cond_0
    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->endMoveItem(Lcom/honeyspace/ui/common/accessibility/CustomAction$EndReason;)V

    return-void

    :cond_1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: endMoveItem"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static synthetic moveItem$suspendImpl(Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;",
            "I",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public static synthetic shouldMakeVirtualView$suspendImpl(Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;",
            "I",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    const/4 p0, 0x0

    invoke-static {p0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public endMoveItem(Lcom/honeyspace/ui/common/accessibility/CustomAction$EndReason;)V
    .locals 1

    const-string v0, "reason"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->host:Landroid/view/View;

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->getHost()Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p1, v0}, Ly0/y0;->j(Landroid/view/View;Ly0/c;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->getHost()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnHoverListener(Landroid/view/View$OnHoverListener;)V

    :cond_0
    iget-object p1, p0, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->context:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iget-object p0, p0, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->observer:Landroid/database/ContentObserver;

    invoke-virtual {p1, p0}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    return-void
.end method

.method public getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->accessibilityUtils:Lcom/honeyspace/common/utils/AccessibilityUtils;

    return-object p0
.end method

.method public final getCellLayout()Lcom/honeyspace/ui/common/CellLayout;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->cellLayout:Lcom/honeyspace/ui/common/CellLayout;

    return-object p0
.end method

.method public getCellRect(I)Landroid/graphics/Rect;
    .locals 0

    new-instance p0, Landroid/graphics/Rect;

    invoke-direct {p0}, Landroid/graphics/Rect;-><init>()V

    return-object p0
.end method

.method public getCellSize()I
    .locals 0

    const/4 p0, -0x1

    return p0
.end method

.method public getContentDescription(I)Ljava/lang/String;
    .locals 0

    const-string p0, ""

    return-object p0
.end method

.method public final getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->context:Landroid/content/Context;

    return-object p0
.end method

.method public final getHoneyExploreByTouchHelper()Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->honeyExploreByTouchHelper:Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "honeyExploreByTouchHelper"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getHost()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->host:Landroid/view/View;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "host"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getIconView()Lcom/honeyspace/ui/common/iconview/IconView;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->iconView:Lcom/honeyspace/ui/common/iconview/IconView;

    return-object p0
.end method

.method public getScope()Lkotlinx/coroutines/CoroutineScope;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public getTouchOffset()Landroid/graphics/Point;
    .locals 0

    new-instance p0, Landroid/graphics/Point;

    invoke-direct {p0}, Landroid/graphics/Point;-><init>()V

    return-object p0
.end method

.method public moveItem(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-static {p0, p1, p2}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->moveItem$suspendImpl(Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public sendMoveEvent(Z)V
    .locals 0

    return-void
.end method

.method public final setHoneyExploreByTouchHelper(Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->honeyExploreByTouchHelper:Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;

    return-void
.end method

.method public final setHost(Landroid/view/View;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->host:Landroid/view/View;

    return-void
.end method

.method public shouldMakeVirtualView(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-static {p0, p1, p2}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->shouldMakeVirtualView$suspendImpl(Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public startMoveItem()V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->host:Landroid/view/View;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->honeyExploreByTouchHelper:Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->getHost()Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->getHoneyExploreByTouchHelper()Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;

    move-result-object v1

    invoke-static {v0, v1}, Ly0/y0;->j(Landroid/view/View;Ly0/c;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->getHost()Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->getHoneyExploreByTouchHelper()Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnHoverListener(Landroid/view/View$OnHoverListener;)V

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "enabled_accessibility_services"

    invoke-static {v1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iget-object p0, p0, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->observer:Landroid/database/ContentObserver;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, p0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method
