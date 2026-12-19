.class public final Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/transition/ShellTransitionManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ClosingTransitionInfo"
.end annotation


# instance fields
.field private animator:Landroid/animation/Animator;

.field private final closeDelegate:Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

.field private closeTransitionEndCallback:Ljava/lang/Runnable;

.field private final componentName:Landroid/content/ComponentName;

.field private startRecentsTransitionCallback:Ljava/lang/Runnable;

.field private startShellTransitionCallback:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>()V
    .locals 9

    .line 1
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0x3f

    const/4 v8, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;-><init>(Landroid/content/ComponentName;Ljava/lang/Runnable;Ljava/lang/Runnable;Ljava/lang/Runnable;Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;Landroid/animation/Animator;ILkotlin/jvm/internal/f;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/ComponentName;Ljava/lang/Runnable;Ljava/lang/Runnable;Ljava/lang/Runnable;Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;Landroid/animation/Animator;)V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->componentName:Landroid/content/ComponentName;

    .line 4
    iput-object p2, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->startShellTransitionCallback:Ljava/lang/Runnable;

    .line 5
    iput-object p3, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->startRecentsTransitionCallback:Ljava/lang/Runnable;

    .line 6
    iput-object p4, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->closeTransitionEndCallback:Ljava/lang/Runnable;

    .line 7
    iput-object p5, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->closeDelegate:Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

    .line 8
    iput-object p6, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->animator:Landroid/animation/Animator;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/ComponentName;Ljava/lang/Runnable;Ljava/lang/Runnable;Ljava/lang/Runnable;Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;Landroid/animation/Animator;ILkotlin/jvm/internal/f;)V
    .locals 1

    and-int/lit8 p8, p7, 0x1

    const/4 v0, 0x0

    if-eqz p8, :cond_0

    move-object p1, v0

    :cond_0
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_1

    move-object p2, v0

    :cond_1
    and-int/lit8 p8, p7, 0x4

    if-eqz p8, :cond_2

    move-object p3, v0

    :cond_2
    and-int/lit8 p8, p7, 0x8

    if-eqz p8, :cond_3

    move-object p4, v0

    :cond_3
    and-int/lit8 p8, p7, 0x10

    if-eqz p8, :cond_4

    move-object p5, v0

    :cond_4
    and-int/lit8 p7, p7, 0x20

    if-eqz p7, :cond_5

    move-object p6, v0

    .line 9
    :cond_5
    invoke-direct/range {p0 .. p6}, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;-><init>(Landroid/content/ComponentName;Ljava/lang/Runnable;Ljava/lang/Runnable;Ljava/lang/Runnable;Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;Landroid/animation/Animator;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;Landroid/content/ComponentName;Ljava/lang/Runnable;Ljava/lang/Runnable;Ljava/lang/Runnable;Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;Landroid/animation/Animator;ILjava/lang/Object;)Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;
    .locals 4

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->componentName:Landroid/content/ComponentName;

    :cond_0
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_1

    iget-object p2, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->startShellTransitionCallback:Ljava/lang/Runnable;

    :cond_1
    move-object p8, p2

    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_2

    iget-object p3, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->startRecentsTransitionCallback:Ljava/lang/Runnable;

    :cond_2
    move-object v0, p3

    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_3

    iget-object p4, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->closeTransitionEndCallback:Ljava/lang/Runnable;

    :cond_3
    move-object v1, p4

    and-int/lit8 p2, p7, 0x10

    if-eqz p2, :cond_4

    iget-object p5, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->closeDelegate:Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

    :cond_4
    move-object v2, p5

    and-int/lit8 p2, p7, 0x20

    if-eqz p2, :cond_5

    iget-object p6, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->animator:Landroid/animation/Animator;

    :cond_5
    move-object v3, p6

    move-object p2, p0

    move-object p3, p1

    move-object p4, p8

    move-object p5, v0

    move-object p6, v1

    move-object p7, v2

    move-object p8, v3

    invoke-virtual/range {p2 .. p8}, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->copy(Landroid/content/ComponentName;Ljava/lang/Runnable;Ljava/lang/Runnable;Ljava/lang/Runnable;Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;Landroid/animation/Animator;)Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Landroid/content/ComponentName;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->componentName:Landroid/content/ComponentName;

    return-object p0
.end method

.method public final component2()Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->startShellTransitionCallback:Ljava/lang/Runnable;

    return-object p0
.end method

.method public final component3()Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->startRecentsTransitionCallback:Ljava/lang/Runnable;

    return-object p0
.end method

.method public final component4()Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->closeTransitionEndCallback:Ljava/lang/Runnable;

    return-object p0
.end method

.method public final component5()Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->closeDelegate:Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

    return-object p0
.end method

.method public final component6()Landroid/animation/Animator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->animator:Landroid/animation/Animator;

    return-object p0
.end method

.method public final copy(Landroid/content/ComponentName;Ljava/lang/Runnable;Ljava/lang/Runnable;Ljava/lang/Runnable;Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;Landroid/animation/Animator;)Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;
    .locals 7

    new-instance p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;-><init>(Landroid/content/ComponentName;Ljava/lang/Runnable;Ljava/lang/Runnable;Ljava/lang/Runnable;Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;Landroid/animation/Animator;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;

    iget-object v1, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->componentName:Landroid/content/ComponentName;

    iget-object v3, p1, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->componentName:Landroid/content/ComponentName;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->startShellTransitionCallback:Ljava/lang/Runnable;

    iget-object v3, p1, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->startShellTransitionCallback:Ljava/lang/Runnable;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->startRecentsTransitionCallback:Ljava/lang/Runnable;

    iget-object v3, p1, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->startRecentsTransitionCallback:Ljava/lang/Runnable;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->closeTransitionEndCallback:Ljava/lang/Runnable;

    iget-object v3, p1, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->closeTransitionEndCallback:Ljava/lang/Runnable;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget-object v1, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->closeDelegate:Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

    iget-object v3, p1, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->closeDelegate:Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->animator:Landroid/animation/Animator;

    iget-object p1, p1, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->animator:Landroid/animation/Animator;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_7

    return v2

    :cond_7
    return v0
.end method

.method public final getAnimator()Landroid/animation/Animator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->animator:Landroid/animation/Animator;

    return-object p0
.end method

.method public final getCloseDelegate()Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->closeDelegate:Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

    return-object p0
.end method

.method public final getCloseTransitionEndCallback()Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->closeTransitionEndCallback:Ljava/lang/Runnable;

    return-object p0
.end method

.method public final getComponentName()Landroid/content/ComponentName;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->componentName:Landroid/content/ComponentName;

    return-object p0
.end method

.method public final getStartRecentsTransitionCallback()Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->startRecentsTransitionCallback:Ljava/lang/Runnable;

    return-object p0
.end method

.method public final getStartShellTransitionCallback()Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->startShellTransitionCallback:Ljava/lang/Runnable;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->componentName:Landroid/content/ComponentName;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/content/ComponentName;->hashCode()I

    move-result v0

    :goto_0
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->startShellTransitionCallback:Ljava/lang/Runnable;

    if-nez v2, :cond_1

    move v2, v1

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_1
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->startRecentsTransitionCallback:Ljava/lang/Runnable;

    if-nez v2, :cond_2

    move v2, v1

    goto :goto_2

    :cond_2
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_2
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->closeTransitionEndCallback:Ljava/lang/Runnable;

    if-nez v2, :cond_3

    move v2, v1

    goto :goto_3

    :cond_3
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_3
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->closeDelegate:Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

    if-nez v2, :cond_4

    move v2, v1

    goto :goto_4

    :cond_4
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_4
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->animator:Landroid/animation/Animator;

    if-nez p0, :cond_5

    goto :goto_5

    :cond_5
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :goto_5
    add-int/2addr v0, v1

    return v0
.end method

.method public final setAnimator(Landroid/animation/Animator;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->animator:Landroid/animation/Animator;

    return-void
.end method

.method public final setCloseTransitionEndCallback(Ljava/lang/Runnable;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->closeTransitionEndCallback:Ljava/lang/Runnable;

    return-void
.end method

.method public final setStartRecentsTransitionCallback(Ljava/lang/Runnable;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->startRecentsTransitionCallback:Ljava/lang/Runnable;

    return-void
.end method

.method public final setStartShellTransitionCallback(Ljava/lang/Runnable;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->startShellTransitionCallback:Ljava/lang/Runnable;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->componentName:Landroid/content/ComponentName;

    iget-object v1, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->startShellTransitionCallback:Ljava/lang/Runnable;

    iget-object v2, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->startRecentsTransitionCallback:Ljava/lang/Runnable;

    iget-object v3, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->closeTransitionEndCallback:Ljava/lang/Runnable;

    iget-object v4, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->closeDelegate:Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->animator:Landroid/animation/Animator;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "ClosingTransitionInfo(componentName="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", startShellTransitionCallback="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", startRecentsTransitionCallback="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", closeTransitionEndCallback="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", closeDelegate="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", animator="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
