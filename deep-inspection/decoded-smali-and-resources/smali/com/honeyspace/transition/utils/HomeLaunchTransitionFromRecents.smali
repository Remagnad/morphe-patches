.class public final Lcom/honeyspace/transition/utils/HomeLaunchTransitionFromRecents;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final INSTANCE:Lcom/honeyspace/transition/utils/HomeLaunchTransitionFromRecents;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/transition/utils/HomeLaunchTransitionFromRecents;

    invoke-direct {v0}, Lcom/honeyspace/transition/utils/HomeLaunchTransitionFromRecents;-><init>()V

    sput-object v0, Lcom/honeyspace/transition/utils/HomeLaunchTransitionFromRecents;->INSTANCE:Lcom/honeyspace/transition/utils/HomeLaunchTransitionFromRecents;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic a(ZLcom/honeyspace/sdk/HoneyScreen;Landroid/view/RemoteAnimationTarget;Landroid/animation/ValueAnimator;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/honeyspace/transition/utils/HomeLaunchTransitionFromRecents;->createLeashAnimator$lambda$1$lambda$0(ZLcom/honeyspace/sdk/HoneyScreen;Landroid/view/RemoteAnimationTarget;Landroid/animation/ValueAnimator;)V

    return-void
.end method

.method public static synthetic createLeashAnimator$default(Lcom/honeyspace/transition/utils/HomeLaunchTransitionFromRecents;Lcom/honeyspace/transition/remote/RemoteAnimationTargets;Lcom/honeyspace/sdk/HoneyScreenManager;ZILjava/lang/Object;)Landroid/animation/ValueAnimator;
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x1

    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/transition/utils/HomeLaunchTransitionFromRecents;->createLeashAnimator(Lcom/honeyspace/transition/remote/RemoteAnimationTargets;Lcom/honeyspace/sdk/HoneyScreenManager;Z)Landroid/animation/ValueAnimator;

    move-result-object p0

    return-object p0
.end method

.method private static final createLeashAnimator$lambda$1$lambda$0(ZLcom/honeyspace/sdk/HoneyScreen;Landroid/view/RemoteAnimationTarget;Landroid/animation/ValueAnimator;)V
    .locals 8

    const-string v0, "$it"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    sget-object v2, Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;->AppClose:Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;

    invoke-virtual {p3}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object v1, p1

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/sdk/HoneyScreen$DefaultImpls;->playContentAnimator$default(Lcom/honeyspace/sdk/HoneyScreen;Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;FZZILjava/lang/Object;)V

    :cond_0
    iget-object p0, p2, Landroid/view/RemoteAnimationTarget;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {p0}, Landroid/app/WindowConfiguration;->getActivityType()I

    move-result p0

    const/4 p1, 0x2

    const-string v0, "null cannot be cast to non-null type kotlin.Float"

    if-eq p0, p1, :cond_2

    const/4 p1, 0x3

    if-eq p0, p1, :cond_1

    new-instance p0, Lcom/android/systemui/shared/launcher/TransactionCompat;

    invoke-direct {p0}, Lcom/android/systemui/shared/launcher/TransactionCompat;-><init>()V

    iget-object p1, p2, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/shared/launcher/TransactionCompat;->setAlpha(Landroid/view/SurfaceControl;F)Lcom/android/systemui/shared/launcher/TransactionCompat;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/systemui/shared/launcher/TransactionCompat;->apply()V

    goto :goto_0

    :cond_1
    new-instance p0, Lcom/android/systemui/shared/launcher/TransactionCompat;

    invoke-direct {p0}, Lcom/android/systemui/shared/launcher/TransactionCompat;-><init>()V

    iget-object p1, p2, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    const/4 p2, 0x1

    int-to-float p2, p2

    invoke-virtual {p3}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p3

    invoke-static {p3, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p3, Ljava/lang/Float;

    invoke-virtual {p3}, Ljava/lang/Float;->floatValue()F

    move-result p3

    sub-float/2addr p2, p3

    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/shared/launcher/TransactionCompat;->setAlpha(Landroid/view/SurfaceControl;F)Lcom/android/systemui/shared/launcher/TransactionCompat;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/systemui/shared/launcher/TransactionCompat;->apply()V

    goto :goto_0

    :cond_2
    new-instance p0, Lcom/android/systemui/shared/launcher/TransactionCompat;

    invoke-direct {p0}, Lcom/android/systemui/shared/launcher/TransactionCompat;-><init>()V

    iget-object p1, p2, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    invoke-virtual {p3}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Ljava/lang/Float;

    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/shared/launcher/TransactionCompat;->setAlpha(Landroid/view/SurfaceControl;F)Lcom/android/systemui/shared/launcher/TransactionCompat;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/systemui/shared/launcher/TransactionCompat;->apply()V

    :goto_0
    return-void
.end method


# virtual methods
.method public final createLeashAnimator(Lcom/honeyspace/transition/remote/RemoteAnimationTargets;Lcom/honeyspace/sdk/HoneyScreenManager;Z)Landroid/animation/ValueAnimator;
    .locals 4

    const-string p0, "targets"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "screenMgr"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x2

    new-array p0, p0, [F

    fill-array-data p0, :array_0

    invoke-static {p0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p0

    const-wide/16 v0, 0xfa

    invoke-virtual {p0, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    sget-object v0, Lcom/honeyspace/sdk/HoneyScreen$Name;->RECENTS:Lcom/honeyspace/sdk/HoneyScreen$Name;

    invoke-interface {p2, v0}, Lcom/honeyspace/sdk/HoneyScreenManager;->getScreen(Lcom/honeyspace/sdk/HoneyScreen$Name;)Lcom/honeyspace/sdk/HoneyScreen;

    move-result-object p2

    invoke-virtual {p1}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->getUnfilteredApps()[Landroid/view/RemoteAnimationTarget;

    move-result-object p1

    if-eqz p1, :cond_0

    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    new-instance v3, Lcom/honeyspace/transition/utils/a;

    invoke-direct {v3, p3, p2, v2}, Lcom/honeyspace/transition/utils/a;-><init>(ZLcom/honeyspace/sdk/HoneyScreen;Landroid/view/RemoteAnimationTarget;)V

    invoke-virtual {p0, v3}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object p0

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method
