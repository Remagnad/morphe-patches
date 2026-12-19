.class public final Lcom/honeyspace/transition/ShellTransitionManager$StartingWindowListener;
.super Lcom/android/wm/shell/startingsurface/f;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/transition/ShellTransitionManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "StartingWindowListener"
.end annotation


# instance fields
.field private bgColor:I

.field private transitionManager:Lcom/honeyspace/transition/ShellTransitionManager;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/ShellTransitionManager;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/wm/shell/startingsurface/f;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$StartingWindowListener;->transitionManager:Lcom/honeyspace/transition/ShellTransitionManager;

    return-void
.end method


# virtual methods
.method public final getBackgroundColor()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$StartingWindowListener;->bgColor:I

    return p0
.end method

.method public final getBgColor()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$StartingWindowListener;->bgColor:I

    return p0
.end method

.method public onTaskLaunching(III)V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager$StartingWindowListener;->transitionManager:Lcom/honeyspace/transition/ShellTransitionManager;

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/honeyspace/transition/ShellTransitionManager;->access$getTaskStartParams$p(Lcom/honeyspace/transition/ShellTransitionManager;)Ljava/util/LinkedHashMap;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-instance v1, Lmm/f;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v1, p2, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, p1, v1}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lmm/f;

    :cond_0
    iput p3, p0, Lcom/honeyspace/transition/ShellTransitionManager$StartingWindowListener;->bgColor:I

    return-void
.end method

.method public final setBgColor(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$StartingWindowListener;->bgColor:I

    return-void
.end method

.method public final setTransitionManager(Lcom/honeyspace/transition/ShellTransitionManager;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$StartingWindowListener;->transitionManager:Lcom/honeyspace/transition/ShellTransitionManager;

    return-void
.end method
