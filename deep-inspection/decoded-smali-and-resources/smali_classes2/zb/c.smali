.class public final Lzb/c;
.super Lzb/g;
.source "SourceFile"


# instance fields
.field public final C:Lcom/honeyspace/sdk/HoneyScreenManager;

.field public final D:Lcom/honeyspace/sdk/HoneyScreen;

.field public final E:Lcom/honeyspace/common/utils/AccessibilityUtils;

.field public final F:Ljava/lang/String;

.field public final G:Lcom/honeyspace/sdk/AppScreen$Normal;

.field public final H:Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/HoneyScreen;Lxb/g0;Lxb/j0;Lcom/honeyspace/common/utils/AccessibilityUtils;)V
    .locals 1

    const-string v0, "honeyScreenManager"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "accessibilityUtils"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2, p4, p5}, Lzb/g;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneyScreenManager;Lxb/g0;Lxb/j0;)V

    iput-object p2, p0, Lzb/c;->C:Lcom/honeyspace/sdk/HoneyScreenManager;

    iput-object p3, p0, Lzb/c;->D:Lcom/honeyspace/sdk/HoneyScreen;

    iput-object p6, p0, Lzb/c;->E:Lcom/honeyspace/common/utils/AccessibilityUtils;

    const-string p2, "HomeAppsTouchController"

    iput-object p2, p0, Lzb/c;->F:Ljava/lang/String;

    sget-object p2, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    iput-object p2, p0, Lzb/c;->G:Lcom/honeyspace/sdk/AppScreen$Normal;

    new-instance p2, Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;

    sget-object p3, Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;->Companion:Lcom/honeyspace/ui/common/touch/TouchDirectionDetector$Companion;

    invoke-virtual {p3}, Lcom/honeyspace/ui/common/touch/TouchDirectionDetector$Companion;->getVERTICAL()Lcom/honeyspace/ui/common/touch/TouchDirectionDetector$Direction;

    move-result-object p3

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    int-to-float p1, p1

    const/4 p4, 0x3

    invoke-direct {p2, p3, p4, p1}, Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;-><init>(Lcom/honeyspace/ui/common/touch/TouchDirectionDetector$Direction;IF)V

    iput-object p2, p0, Lzb/c;->H:Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;

    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 3

    iget-object v0, p0, Lzb/c;->D:Lcom/honeyspace/sdk/HoneyScreen;

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreen;->getCurrentChangeState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v1

    sget-object v2, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-static {v1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreen;->getCurrentHoneyState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v1

    invoke-static {v1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreen;->getCurrentChangeState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/HomeScreen$Transition;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Transition;

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    sget-object v0, Lcom/honeyspace/ui/common/util/EditLockPopup;->INSTANCE:Lcom/honeyspace/ui/common/util/EditLockPopup;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/util/EditLockPopup;->isShown()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lzb/g;->j:Lum/a;

    invoke-interface {v0}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object p0, p0, Lzb/c;->C:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneyScreenManager;->isOpenFolderMode()Z

    move-result p0

    if-nez p0, :cond_2

    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final c()Lcom/honeyspace/sdk/HoneyState;
    .locals 0

    iget-object p0, p0, Lzb/c;->G:Lcom/honeyspace/sdk/AppScreen$Normal;

    return-object p0
.end method

.method public final d()Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;
    .locals 0

    iget-object p0, p0, Lzb/c;->H:Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lzb/c;->F:Ljava/lang/String;

    return-object p0
.end method

.method public final onControllerTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    iget-object v0, p0, Lzb/c;->E:Lcom/honeyspace/common/utils/AccessibilityUtils;

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isMoveMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-super {p0, p1}, Lzb/g;->onControllerTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method
