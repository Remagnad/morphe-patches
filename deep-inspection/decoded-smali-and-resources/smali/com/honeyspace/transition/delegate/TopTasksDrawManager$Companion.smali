.class public final Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/transition/delegate/TopTasksDrawManager;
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
    invoke-direct {p0}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;-><init>()V

    return-void
.end method

.method public static synthetic repeatOnUpdate$default(Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;Lum/c;Lum/c;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    sget-object p2, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion$repeatOnUpdate$1;->INSTANCE:Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion$repeatOnUpdate$1;

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;->repeatOnUpdate(Lum/c;Lum/c;)V

    return-void
.end method


# virtual methods
.method public final animateToFinalPosition(Landroid/graphics/RectF;)V
    .locals 1

    const-string v0, "position"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;->getINSTANCE()Lcom/honeyspace/transition/delegate/TopTasksDrawManager;

    move-result-object p0

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->access$getAnim$p(Lcom/honeyspace/transition/delegate/TopTasksDrawManager;)Lcom/honeyspace/transition/anim/RectFAnimation;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/anim/RectFAnimation;->animateToFinalPosition(Landroid/graphics/RectF;)V

    return-void
.end method

.method public final animationSpeed(Z)V
    .locals 0

    invoke-virtual {p0}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;->getINSTANCE()Lcom/honeyspace/transition/delegate/TopTasksDrawManager;

    move-result-object p0

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->access$getAnim$p(Lcom/honeyspace/transition/delegate/TopTasksDrawManager;)Lcom/honeyspace/transition/anim/RectFAnimation;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/anim/RectFAnimation;->animationSpeed(Z)V

    return-void
.end method

.method public final clear()V
    .locals 2

    invoke-virtual {p0}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;->getINSTANCE()Lcom/honeyspace/transition/delegate/TopTasksDrawManager;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion$clear$1;->INSTANCE:Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion$clear$1;

    invoke-static {v0, v1}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->access$setCurrentUpdater$p(Lcom/honeyspace/transition/delegate/TopTasksDrawManager;Lum/c;)V

    invoke-virtual {p0}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;->getINSTANCE()Lcom/honeyspace/transition/delegate/TopTasksDrawManager;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion$clear$2;->INSTANCE:Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion$clear$2;

    invoke-static {v0, v1}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->access$setUpdaterChangedListener$p(Lcom/honeyspace/transition/delegate/TopTasksDrawManager;Lum/c;)V

    invoke-virtual {p0}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;->getINSTANCE()Lcom/honeyspace/transition/delegate/TopTasksDrawManager;

    move-result-object p0

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->access$getAnim$p(Lcom/honeyspace/transition/delegate/TopTasksDrawManager;)Lcom/honeyspace/transition/anim/RectFAnimation;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/transition/anim/RectFAnimation;->skipToEnd()V

    return-void
.end method

.method public final getINSTANCE()Lcom/honeyspace/transition/delegate/TopTasksDrawManager;
    .locals 0

    invoke-static {}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->access$getINSTANCE$delegate$cp()Lmm/d;

    move-result-object p0

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;

    return-object p0
.end method

.method public final repeatOnUpdate(Lum/c;Lum/c;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/c;",
            "Lum/c;",
            ")V"
        }
    .end annotation

    const-string v0, "updater"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onUpdaterChanged"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;->getINSTANCE()Lcom/honeyspace/transition/delegate/TopTasksDrawManager;

    move-result-object p0

    invoke-static {p0, p1, p2}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->access$repeatOnUpdate(Lcom/honeyspace/transition/delegate/TopTasksDrawManager;Lum/c;Lum/c;)V

    return-void
.end method

.method public final reset(Landroid/graphics/RectF;)V
    .locals 1

    const-string v0, "position"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;->getINSTANCE()Lcom/honeyspace/transition/delegate/TopTasksDrawManager;

    move-result-object p0

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->access$getRectf$p(Lcom/honeyspace/transition/delegate/TopTasksDrawManager;)Landroid/graphics/RectF;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    return-void
.end method

.method public final runOnceOnEnd(Lum/a;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation

    const-string v0, "endCallback"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;->getINSTANCE()Lcom/honeyspace/transition/delegate/TopTasksDrawManager;

    move-result-object v0

    invoke-static {v0}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->access$getAnim$p(Lcom/honeyspace/transition/delegate/TopTasksDrawManager;)Lcom/honeyspace/transition/anim/RectFAnimation;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/anim/RectFAnimation;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;->getINSTANCE()Lcom/honeyspace/transition/delegate/TopTasksDrawManager;

    move-result-object p0

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->access$getAnim$p(Lcom/honeyspace/transition/delegate/TopTasksDrawManager;)Lcom/honeyspace/transition/anim/RectFAnimation;

    move-result-object p0

    new-instance v0, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion$runOnceOnEnd$1;

    invoke-direct {v0, p1}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion$runOnceOnEnd$1;-><init>(Lum/a;)V

    invoke-virtual {p0, v0}, Lcom/honeyspace/transition/anim/RectFAnimation;->addEndListener(Lum/a;)V

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Lum/a;->invoke()Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;->getINSTANCE()Lcom/honeyspace/transition/delegate/TopTasksDrawManager;

    move-result-object p0

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->access$getAnim$p(Lcom/honeyspace/transition/delegate/TopTasksDrawManager;)Lcom/honeyspace/transition/anim/RectFAnimation;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/transition/anim/RectFAnimation;->clearEndListener()V

    :goto_0
    return-void
.end method

.method public final setPosition(Landroid/graphics/RectF;)V
    .locals 1

    const-string v0, "position"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;->getINSTANCE()Lcom/honeyspace/transition/delegate/TopTasksDrawManager;

    move-result-object v0

    invoke-static {v0}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->access$getAnim$p(Lcom/honeyspace/transition/delegate/TopTasksDrawManager;)Lcom/honeyspace/transition/anim/RectFAnimation;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/honeyspace/transition/anim/RectFAnimation;->animateToFinalPosition(Landroid/graphics/RectF;)V

    invoke-virtual {p0}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;->getINSTANCE()Lcom/honeyspace/transition/delegate/TopTasksDrawManager;

    move-result-object p0

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->access$getAnim$p(Lcom/honeyspace/transition/delegate/TopTasksDrawManager;)Lcom/honeyspace/transition/anim/RectFAnimation;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/transition/anim/RectFAnimation;->skipToEnd()V

    return-void
.end method
