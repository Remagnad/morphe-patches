.class public final Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate$Companion;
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

.field public static final Companion:Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate$Companion;

.field public static final HOME_PIP_ANIMATION_DURATION_MS:J = 0x15eL


# instance fields
.field private contentOverlay:Landroid/view/SurfaceControl;

.field private final contentsAnimator$delegate:Ljava/util/Map;

.field private final context:Landroid/content/Context;

.field public pipSurfaceTransaction:Landroid/window/PictureInPictureSurfaceTransaction;

.field private final screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

.field private final tag:Ljava/lang/String;

.field public targetView:Landroid/view/View;


# direct methods
.method public static constructor <clinit>()V
    .locals 6

    const/16 v0, 0xb

    new-array v0, v0, [Lbn/o;

    new-instance v1, Lkotlin/jvm/internal/s;

    const-class v2, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;

    const-string v3, "contentsAnimator"

    const-string v4, "getContentsAnimator()Lcom/honeyspace/transition/anim/ContentsAnimator;"

    const/4 v5, 0x0

    invoke-direct {v1, v2, v3, v4, v5}, Lkotlin/jvm/internal/s;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    sget-object v3, Lkotlin/jvm/internal/a0;->a:Lkotlin/jvm/internal/b0;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aput-object v1, v0, v5

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v3, "runningTaskTarget"

    const-string v4, "<v#0>"

    invoke-direct {v1, v2, v3, v4}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x1

    aput-object v1, v0, v3

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v3, "recentsAnimationTargets"

    const-string v4, "<v#1>"

    invoke-direct {v1, v2, v3, v4}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x2

    aput-object v1, v0, v3

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v3, "startBounds"

    const-string v4, "<v#2>"

    invoke-direct {v1, v2, v3, v4}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x3

    aput-object v1, v0, v3

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v3, "destinationBounds"

    const-string v4, "<v#3>"

    invoke-direct {v1, v2, v3, v4}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x4

    aput-object v1, v0, v3

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v3, "cornerRadius"

    const-string v4, "<v#4>"

    invoke-direct {v1, v2, v3, v4}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x5

    aput-object v1, v0, v3

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v3, "shadowRadius"

    const-string v4, "<v#5>"

    invoke-direct {v1, v2, v3, v4}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x6

    aput-object v1, v0, v3

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v3, "windowRotation"

    const-string v4, "<v#6>"

    invoke-direct {v1, v2, v3, v4}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x7

    aput-object v1, v0, v3

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v3, "homeRotation"

    const-string v4, "<v#7>"

    invoke-direct {v1, v2, v3, v4}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v3, 0x8

    aput-object v1, v0, v3

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v3, "attachedView"

    const-string v4, "<v#8>"

    invoke-direct {v1, v2, v3, v4}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v3, 0x9

    aput-object v1, v0, v3

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v3, "homeToWindowPositionMap"

    const-string v4, "<v#9>"

    invoke-direct {v1, v2, v3, v4}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xa

    aput-object v1, v0, v2

    sput-object v0, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->$$delegatedProperties:[Lbn/o;

    new-instance v0, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->Companion:Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneyScreenManager;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/honeyspace/sdk/HoneyScreenManager;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Lcom/honeyspace/transition/anim/BaseAppTransition;",
            ">;)V"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "screenMgr"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "transitions"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    const-string p1, "HomePipAnimationDelegate"

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->tag:Ljava/lang/String;

    iput-object p3, p0, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->contentsAnimator$delegate:Ljava/util/Map;

    return-void
.end method

.method public static final synthetic access$getContext$p(Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->context:Landroid/content/Context;

    return-object p0
.end method

.method public static final synthetic access$getCurrentShellAnimator$lambda$1(Ljava/util/Map;)Lcom/honeyspace/transition/remote/RemoteAnimationTargets;
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->getCurrentShellAnimator$lambda$1(Ljava/util/Map;)Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    move-result-object p0

    return-object p0
.end method

.method private final getContentsAnimator()Lcom/honeyspace/transition/anim/ContentsAnimator;
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->contentsAnimator$delegate:Ljava/util/Map;

    sget-object v0, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->$$delegatedProperties:[Lbn/o;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/transition/anim/ContentsAnimator;

    return-object p0
.end method

.method private static final getCurrentShellAnimator$lambda$0(Ljava/util/Map;)Landroid/view/RemoteAnimationTarget;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Landroid/view/RemoteAnimationTarget;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->$$delegatedProperties:[Lbn/o;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/RemoteAnimationTarget;

    return-object p0
.end method

.method private static final getCurrentShellAnimator$lambda$1(Ljava/util/Map;)Lcom/honeyspace/transition/remote/RemoteAnimationTargets;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Lcom/honeyspace/transition/remote/RemoteAnimationTargets;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->$$delegatedProperties:[Lbn/o;

    const/4 v1, 0x2

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    return-object p0
.end method

.method private static final getCurrentShellAnimator$lambda$2(Ljava/util/Map;)Landroid/graphics/RectF;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Landroid/graphics/RectF;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->$$delegatedProperties:[Lbn/o;

    const/4 v1, 0x3

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/RectF;

    return-object p0
.end method

.method private static final getCurrentShellAnimator$lambda$3(Ljava/util/Map;)Landroid/graphics/Rect;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Landroid/graphics/Rect;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->$$delegatedProperties:[Lbn/o;

    const/4 v1, 0x4

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/Rect;

    return-object p0
.end method

.method private static final getCurrentShellAnimator$lambda$4(Ljava/util/Map;)I
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)I"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->$$delegatedProperties:[Lbn/o;

    const/4 v1, 0x5

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method private static final getCurrentShellAnimator$lambda$5(Ljava/util/Map;)I
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)I"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->$$delegatedProperties:[Lbn/o;

    const/4 v1, 0x6

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method private static final getCurrentShellAnimator$lambda$6(Ljava/util/Map;)I
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)I"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->$$delegatedProperties:[Lbn/o;

    const/4 v1, 0x7

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method private static final getCurrentShellAnimator$lambda$7(Ljava/util/Map;)I
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)I"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->$$delegatedProperties:[Lbn/o;

    const/16 v1, 0x8

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method private static final getCurrentShellAnimator$lambda$8(Ljava/util/Map;)Landroid/view/View;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Landroid/view/View;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->$$delegatedProperties:[Lbn/o;

    const/16 v1, 0x9

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    return-object p0
.end method

.method private static final getCurrentShellAnimator$lambda$9(Ljava/util/Map;)Landroid/graphics/Matrix;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Landroid/graphics/Matrix;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->$$delegatedProperties:[Lbn/o;

    const/16 v1, 0xa

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/Matrix;

    return-object p0
.end method


# virtual methods
.method public destroy()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->destroy(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)V

    return-void
.end method

.method public endAnimation()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->endAnimation(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)V

    return-void
.end method

.method public getComponentName()Landroid/content/ComponentName;
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->getComponentName(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)Landroid/content/ComponentName;

    move-result-object p0

    return-object p0
.end method

.method public final getContentOverlay()Landroid/view/SurfaceControl;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->contentOverlay:Landroid/view/SurfaceControl;

    return-object p0
.end method

.method public getCornerRadius()F
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->getCornerRadius(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)F

    move-result p0

    return p0
.end method

.method public getCurrentRect()Landroid/graphics/RectF;
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->getCurrentRect(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)Landroid/graphics/RectF;

    move-result-object p0

    return-object p0
.end method

.method public getCurrentShellAnimator(Ljava/util/Map;)Landroid/animation/AnimatorSet;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Landroid/animation/AnimatorSet;"
        }
    .end annotation

    const-string v0, "transitionInfo"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "getCurrentShellAnimator() called with: transitionInfo = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 3
    invoke-static {p1}, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->getCurrentShellAnimator$lambda$0(Ljava/util/Map;)Landroid/view/RemoteAnimationTarget;

    move-result-object v0

    iget-object v0, v0, Landroid/view/RemoteAnimationTarget;->taskInfo:Landroid/app/ActivityManager$RunningTaskInfo;

    .line 4
    new-instance v1, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$Builder;

    invoke-direct {v1}, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$Builder;-><init>()V

    .line 5
    iget-object v2, p0, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->context:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$Builder;->setContext(Landroid/content/Context;)Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$Builder;

    move-result-object v1

    .line 6
    invoke-static {p1}, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->getCurrentShellAnimator$lambda$0(Ljava/util/Map;)Landroid/view/RemoteAnimationTarget;

    move-result-object v2

    iget v2, v2, Landroid/view/RemoteAnimationTarget;->taskId:I

    invoke-virtual {v1, v2}, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$Builder;->setTaskId(I)Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$Builder;

    move-result-object v1

    .line 7
    iget-object v2, v0, Landroid/app/ActivityManager$RunningTaskInfo;->topActivity:Landroid/content/ComponentName;

    invoke-virtual {v1, v2}, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$Builder;->setComponentName(Landroid/content/ComponentName;)Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$Builder;

    move-result-object v1

    .line 8
    invoke-static {p1}, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->getCurrentShellAnimator$lambda$0(Ljava/util/Map;)Landroid/view/RemoteAnimationTarget;

    move-result-object v2

    iget-object v2, v2, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    invoke-virtual {v1, v2}, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$Builder;->setLeash(Landroid/view/SurfaceControl;)Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$Builder;

    move-result-object v1

    .line 9
    iget-object v2, v0, Landroid/app/ActivityManager$RunningTaskInfo;->pictureInPictureParams:Landroid/app/PictureInPictureParams;

    invoke-virtual {v2}, Landroid/app/PictureInPictureParams;->getSourceRectHint()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$Builder;->setSourceRectHint(Landroid/graphics/Rect;)Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$Builder;

    move-result-object v1

    .line 10
    iget-object v2, v0, Landroid/app/ActivityManager$RunningTaskInfo;->configuration:Landroid/content/res/Configuration;

    iget-object v2, v2, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v2}, Landroid/app/WindowConfiguration;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$Builder;->setAppBounds(Landroid/graphics/Rect;)Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$Builder;

    move-result-object v1

    .line 11
    invoke-static {p1}, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->getCurrentShellAnimator$lambda$9(Ljava/util/Map;)Landroid/graphics/Matrix;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$Builder;->setHomeToWindowPositionMap(Landroid/graphics/Matrix;)Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$Builder;

    move-result-object v1

    .line 12
    invoke-static {p1}, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->getCurrentShellAnimator$lambda$2(Ljava/util/Map;)Landroid/graphics/RectF;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$Builder;->setStartBounds(Landroid/graphics/RectF;)Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$Builder;

    move-result-object v1

    .line 13
    invoke-static {p1}, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->getCurrentShellAnimator$lambda$3(Ljava/util/Map;)Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$Builder;->setDestinationBounds(Landroid/graphics/Rect;)Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$Builder;

    move-result-object v1

    .line 14
    invoke-static {p1}, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->getCurrentShellAnimator$lambda$4(Ljava/util/Map;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$Builder;->setCornerRadius(I)Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$Builder;

    move-result-object v1

    .line 15
    invoke-static {p1}, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->getCurrentShellAnimator$lambda$5(Ljava/util/Map;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$Builder;->setShadowRadius(I)Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$Builder;

    move-result-object v1

    .line 16
    invoke-static {p1}, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->getCurrentShellAnimator$lambda$8(Ljava/util/Map;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$Builder;->setAttachedView(Landroid/view/View;)Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$Builder;

    move-result-object v1

    .line 17
    invoke-static {p1}, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->getCurrentShellAnimator$lambda$7(Ljava/util/Map;)I

    move-result v2

    if-nez v2, :cond_1

    .line 18
    invoke-static {p1}, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->getCurrentShellAnimator$lambda$6(Ljava/util/Map;)I

    move-result v2

    const/4 v3, 0x1

    if-eq v2, v3, :cond_0

    invoke-static {p1}, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->getCurrentShellAnimator$lambda$6(Ljava/util/Map;)I

    move-result v2

    const/4 v3, 0x3

    if-ne v2, v3, :cond_1

    .line 19
    :cond_0
    invoke-static {p1}, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->getCurrentShellAnimator$lambda$9(Ljava/util/Map;)Landroid/graphics/Matrix;

    move-result-object v2

    .line 20
    invoke-static {p1}, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->getCurrentShellAnimator$lambda$6(Ljava/util/Map;)I

    move-result v3

    .line 21
    iget-object v0, v0, Landroid/app/ActivityManager$RunningTaskInfo;->displayCutoutInsets:Landroid/graphics/Rect;

    .line 22
    invoke-virtual {v1, v2, v3, v0}, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$Builder;->setFromRotation(Landroid/graphics/Matrix;ILandroid/graphics/Rect;)Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$Builder;

    .line 23
    :cond_1
    invoke-static {p1}, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->getCurrentShellAnimator$lambda$1(Ljava/util/Map;)Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->getWallpapers()[Landroid/view/RemoteAnimationTarget;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-static {v0}, Lnm/j;->g1([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/RemoteAnimationTarget;

    if-eqz v0, :cond_2

    .line 24
    iget-object v0, v0, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    invoke-virtual {v1, v0}, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$Builder;->setWallpaper(Landroid/view/SurfaceControl;)Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$Builder;

    .line 25
    :cond_2
    invoke-virtual {v1}, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$Builder;->build()Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;

    move-result-object v0

    .line 26
    invoke-virtual {v0}, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->getContentOverlay()Landroid/view/SurfaceControl;

    move-result-object v1

    iput-object v1, p0, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->contentOverlay:Landroid/view/SurfaceControl;

    const/4 v1, 0x2

    new-array v1, v1, [F

    .line 27
    fill-array-data v1, :array_0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    const-string v2, "getCurrentShellAnimator$lambda$13"

    .line 28
    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 29
    new-instance v2, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate$getCurrentShellAnimator$lambda$13$$inlined$doOnStart$1;

    invoke-direct {v2, v0, p0, p1}, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate$getCurrentShellAnimator$lambda$13$$inlined$doOnStart$1;-><init>(Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;Ljava/util/Map;)V

    .line 30
    invoke-virtual {v1, v2}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 31
    new-instance p1, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate$getCurrentShellAnimator$lambda$13$$inlined$doOnEnd$1;

    invoke-direct {p1, p0, v0}, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate$getCurrentShellAnimator$lambda$13$$inlined$doOnEnd$1;-><init>(Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;)V

    .line 32
    invoke-virtual {v1, p1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 33
    new-instance p1, Landroid/animation/AnimatorSet;

    invoke-direct {p1}, Landroid/animation/AnimatorSet;-><init>()V

    .line 34
    invoke-virtual {p1, v1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 35
    invoke-direct {p0}, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->getContentsAnimator()Lcom/honeyspace/transition/anim/ContentsAnimator;

    move-result-object v2

    .line 36
    iget-object v3, p0, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    .line 37
    sget-object v4, Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;->AppClose:Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;

    const-wide/16 v5, 0x15e

    move-object v7, p1

    .line 38
    invoke-virtual/range {v2 .. v7}, Lcom/honeyspace/transition/anim/ContentsAnimator;->create(Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;JLandroid/animation/AnimatorSet;)Landroid/animation/ValueAnimator;

    move-result-object p0

    .line 39
    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-object p1

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public getCurrentShellAnimator([Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;Landroid/graphics/RectF;FZZ)Landroid/animation/AnimatorSet;
    .locals 0

    .line 1
    invoke-static/range {p0 .. p8}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->getCurrentShellAnimator(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;Landroid/graphics/RectF;FZZ)Landroid/animation/AnimatorSet;

    move-result-object p0

    return-object p0
.end method

.method public getLaunchId()I
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->getLaunchId(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)I

    move-result p0

    return p0
.end method

.method public final getPipSurfaceTransaction()Landroid/window/PictureInPictureSurfaceTransaction;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->pipSurfaceTransaction:Landroid/window/PictureInPictureSurfaceTransaction;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "pipSurfaceTransaction"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getPipTransaction()Landroid/window/PictureInPictureSurfaceTransaction;
    .locals 0

    invoke-virtual {p0}, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->getPipSurfaceTransaction()Landroid/window/PictureInPictureSurfaceTransaction;

    move-result-object p0

    return-object p0
.end method

.method public getProgress()Lmm/f;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lmm/f;"
        }
    .end annotation

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->getProgress(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)Lmm/f;

    move-result-object p0

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final getTargetView()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->targetView:Landroid/view/View;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "targetView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public onAnimationCancelled()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->onAnimationCancelled(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)V

    return-void
.end method

.method public bridge synthetic onAnimationStart(I[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/view/IRemoteAnimationFinishedCallback;)V
    .locals 0

    .line 1
    check-cast p5, Lcom/honeyspace/transition/anim/AnimationResult;

    invoke-virtual/range {p0 .. p5}, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->onAnimationStart(I[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/transition/anim/AnimationResult;)V

    return-void
.end method

.method public onAnimationStart(I[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/transition/anim/AnimationResult;)V
    .locals 0

    const-string p1, "onAnimationStart"

    .line 2
    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public playAppEnterCancelRunnable()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->playAppEnterCancelRunnable(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)V

    return-void
.end method

.method public playTransferCallback()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->playTransferCallback(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)V

    return-void
.end method

.method public setCancelAnimationDelegate(Lcom/honeyspace/transition/delegate/CancelAnimationDelegate;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->setCancelAnimationDelegate(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;Lcom/honeyspace/transition/delegate/CancelAnimationDelegate;)V

    return-void
.end method

.method public setInfo(Lcom/honeyspace/sdk/transition/ShellTransition$Info;Ljava/util/LinkedHashMap;Lcom/honeyspace/transition/utils/RunnableList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/transition/ShellTransition$Info;",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/Integer;",
            "Lmm/f;",
            ">;",
            "Lcom/honeyspace/transition/utils/RunnableList;",
            ")V"
        }
    .end annotation

    const-string p2, "info"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getTargetView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->setTargetView(Landroid/view/View;)V

    return-void
.end method

.method public final setPipSurfaceTransaction(Landroid/window/PictureInPictureSurfaceTransaction;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->pipSurfaceTransaction:Landroid/window/PictureInPictureSurfaceTransaction;

    return-void
.end method

.method public final setTargetView(Landroid/view/View;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->targetView:Landroid/view/View;

    return-void
.end method
