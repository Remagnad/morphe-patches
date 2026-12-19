.class public abstract Lcom/honeyspace/gesture/inputconsumer/InputConsumer;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;,
        Lcom/honeyspace/gesture/inputconsumer/InputConsumer$OnFinishListener;
    }
.end annotation


# static fields
.field static final synthetic $$delegatedProperties:[Lbn/o;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lbn/o;"
        }
    .end annotation
.end field

.field public static final Companion:Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;

.field private static final NO_OP:Lcom/honeyspace/gesture/inputconsumer/InputConsumer;


# instance fields
.field private action:Lcom/honeyspace/gesture/session/ActionListener;

.field private final activated$delegate:Lxm/d;

.field private final activatedCallbacks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lum/c;",
            ">;"
        }
    .end annotation
.end field

.field private cancelByActivated:Z

.field private delegateActivated:Z

.field private final finishedCallbacks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/honeyspace/gesture/inputconsumer/InputConsumer$OnFinishListener;",
            ">;"
        }
    .end annotation
.end field

.field private final inputConsumerScope$delegate:Lmm/d;

.field private outFromGestureRegion:Z

.field private settledAction:Lcom/honeyspace/gesture/session/SettledListener;

.field private useKeyInject:Z


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/4 v0, 0x1

    new-array v0, v0, [Lbn/o;

    new-instance v1, Lkotlin/jvm/internal/m;

    const-class v2, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    const-string v3, "activated"

    const-string v4, "getActivated()Z"

    invoke-direct {v1, v2, v3, v4}, Lkotlin/jvm/internal/m;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    sget-object v2, Lkotlin/jvm/internal/a0;->a:Lkotlin/jvm/internal/b0;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sput-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->$$delegatedProperties:[Lbn/o;

    new-instance v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->Companion:Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;

    new-instance v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion$NO_OP$1;

    invoke-direct {v0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion$NO_OP$1;-><init>()V

    sput-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->NO_OP:Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/honeyspace/gesture/inputconsumer/b;

    invoke-direct {v0}, Lcom/honeyspace/gesture/inputconsumer/b;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->action:Lcom/honeyspace/gesture/session/ActionListener;

    new-instance v0, Lcom/honeyspace/gesture/inputconsumer/c;

    invoke-direct {v0}, Lcom/honeyspace/gesture/inputconsumer/c;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->settledAction:Lcom/honeyspace/gesture/session/SettledListener;

    new-instance v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer$inputConsumerScope$2;

    invoke-direct {v0, p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer$inputConsumerScope$2;-><init>(Lcom/honeyspace/gesture/inputconsumer/InputConsumer;)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->inputConsumerScope$delegate:Lmm/d;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->finishedCallbacks:Ljava/util/List;

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/honeyspace/gesture/inputconsumer/InputConsumer$special$$inlined$observable$1;

    invoke-direct {v1, v0, p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer$special$$inlined$observable$1;-><init>(Ljava/lang/Object;Lcom/honeyspace/gesture/inputconsumer/InputConsumer;)V

    iput-object v1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->activated$delegate:Lxm/d;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->activatedCallbacks:Ljava/util/List;

    return-void
.end method

.method public static synthetic a(Lcom/honeyspace/gesture/entity/SettledEvent;)V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->settledAction$lambda$1(Lcom/honeyspace/gesture/entity/SettledEvent;)V

    return-void
.end method

.method public static final synthetic access$getActivatedCallbacks$p(Lcom/honeyspace/gesture/inputconsumer/InputConsumer;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->activatedCallbacks:Ljava/util/List;

    return-object p0
.end method

.method public static final synthetic access$getFinishedCallbacks$p(Lcom/honeyspace/gesture/inputconsumer/InputConsumer;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->finishedCallbacks:Ljava/util/List;

    return-object p0
.end method

.method public static final synthetic access$getNO_OP$cp()Lcom/honeyspace/gesture/inputconsumer/InputConsumer;
    .locals 1

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->NO_OP:Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    return-object v0
.end method

.method public static final synthetic access$repeatOnFinish(Lcom/honeyspace/gesture/inputconsumer/InputConsumer;Lum/c;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->repeatOnFinish(Lum/c;)V

    return-void
.end method

.method private static final action$lambda$0(Lcom/honeyspace/gesture/entity/ActionEvent;)V
    .locals 1

    const-string v0, "it"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic b(Lcom/honeyspace/gesture/entity/ActionEvent;)V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->action$lambda$0(Lcom/honeyspace/gesture/entity/ActionEvent;)V

    return-void
.end method

.method private final repeatOnFinish(Lum/c;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/c;",
            ")V"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->finishedCallbacks:Ljava/util/List;

    new-instance v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer$sam$com_honeyspace_gesture_inputconsumer_InputConsumer_OnFinishListener$0;

    invoke-direct {v0, p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer$sam$com_honeyspace_gesture_inputconsumer_InputConsumer_OnFinishListener$0;-><init>(Lum/c;)V

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private static final settledAction$lambda$1(Lcom/honeyspace/gesture/entity/SettledEvent;)V
    .locals 1

    const-string v0, "it"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public allowInterceptByParent()V
    .locals 0

    return-void
.end method

.method public finishTaskMoveAnimation()V
    .locals 0

    return-void
.end method

.method public final getAction()Lcom/honeyspace/gesture/session/ActionListener;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->action:Lcom/honeyspace/gesture/session/ActionListener;

    return-object p0
.end method

.method public final getActivated()Z
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->activated$delegate:Lxm/d;

    sget-object v1, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->$$delegatedProperties:[Lbn/o;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Lxm/c;->getValue(Ljava/lang/Object;Lbn/o;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public final getCancelByActivated()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->cancelByActivated:Z

    return p0
.end method

.method public final getDelegateActivated()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->delegateActivated:Z

    return p0
.end method

.method public final getInputConsumerScope()Lkotlinx/coroutines/CoroutineScope;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->inputConsumerScope$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkotlinx/coroutines/CoroutineScope;

    return-object p0
.end method

.method public abstract getName()Ljava/lang/String;
.end method

.method public final getSettledAction()Lcom/honeyspace/gesture/session/SettledListener;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->settledAction:Lcom/honeyspace/gesture/session/SettledListener;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final getUseKeyInject()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->useKeyInject:Z

    return p0
.end method

.method public final isNoGestureRegion(Landroid/view/MotionEvent;Lcom/honeyspace/gesture/region/RegionManager$RegionType;Lcom/honeyspace/gesture/region/RegionManager;)Z
    .locals 3

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "regionType"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "regionManager"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v1, 0x1

    :try_start_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-interface {p3, v2, p1}, Lcom/honeyspace/gesture/region/RegionManager;->getRegionType(FF)Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    move-result-object p1
    :try_end_0
    .catch Ljava/util/NoSuchElementException; {:try_start_0 .. :try_end_0} :catch_0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->outFromGestureRegion:Z

    if-eqz p0, :cond_0

    if-ne p1, p2, :cond_0

    move v0, v1

    :cond_0
    return v0

    :catch_0
    iput-boolean v1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->outFromGestureRegion:Z

    return v0
.end method

.method public final launchOnActivate(Lum/c;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/c;",
            ")V"
        }
    .end annotation

    const-string v0, "action"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->activatedCallbacks:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final motionEvent(Landroid/view/MotionEvent;)V
    .locals 6

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->onMotionEvent(Landroid/view/MotionEvent;)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->activatedCallbacks:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getInputConsumerScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/gesture/inputconsumer/InputConsumer$motionEvent$1;

    const/4 p1, 0x0

    invoke-direct {v3, p0, p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer$motionEvent$1;-><init>(Lcom/honeyspace/gesture/inputconsumer/InputConsumer;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :goto_0
    return-void
.end method

.method public onConsumerAboutToBeSwitched()V
    .locals 0

    return-void
.end method

.method public onGestureMotionEvent(Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;)V
    .locals 0

    const-string p0, "event"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onMotionEvent(Landroid/view/MotionEvent;)V
    .locals 0

    const-string p0, "event"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public final setAction(Lcom/honeyspace/gesture/session/ActionListener;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->action:Lcom/honeyspace/gesture/session/ActionListener;

    return-void
.end method

.method public final setActivated(Z)V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->activated$delegate:Lxm/d;

    sget-object v1, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->$$delegatedProperties:[Lbn/o;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {v0, p0, v1, p1}, Lxm/d;->setValue(Ljava/lang/Object;Lbn/o;Ljava/lang/Object;)V

    return-void
.end method

.method public final setCancelByActivated(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->cancelByActivated:Z

    return-void
.end method

.method public final setDelegateActivated(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->delegateActivated:Z

    return-void
.end method

.method public final setSettledAction(Lcom/honeyspace/gesture/session/SettledListener;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->settledAction:Lcom/honeyspace/gesture/session/SettledListener;

    return-void
.end method

.method public final setUseKeyInject(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->useKeyInject:Z

    return-void
.end method
