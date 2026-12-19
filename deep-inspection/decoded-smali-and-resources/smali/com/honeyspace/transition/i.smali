.class public final synthetic Lcom/honeyspace/transition/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:Lcom/honeyspace/transition/ShellTransitionManager;

.field public final synthetic h:Z

.field public final synthetic i:Z

.field public final synthetic j:Z

.field public final synthetic k:Landroid/view/IRecentsAnimationController;

.field public final synthetic l:Lcom/honeyspace/sdk/transition/RecentsAnimation;

.field public final synthetic m:[Landroid/view/RemoteAnimationTarget;

.field public final synthetic n:[Landroid/view/RemoteAnimationTarget;

.field public final synthetic o:Landroid/graphics/Rect;

.field public final synthetic p:Landroid/graphics/Rect;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/transition/ShellTransitionManager;ZZZLandroid/view/IRecentsAnimationController;Lcom/honeyspace/sdk/transition/RecentsAnimation;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/Rect;Landroid/graphics/Rect;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/i;->e:Lcom/honeyspace/transition/ShellTransitionManager;

    iput-boolean p2, p0, Lcom/honeyspace/transition/i;->h:Z

    iput-boolean p3, p0, Lcom/honeyspace/transition/i;->i:Z

    iput-boolean p4, p0, Lcom/honeyspace/transition/i;->j:Z

    iput-object p5, p0, Lcom/honeyspace/transition/i;->k:Landroid/view/IRecentsAnimationController;

    iput-object p6, p0, Lcom/honeyspace/transition/i;->l:Lcom/honeyspace/sdk/transition/RecentsAnimation;

    iput-object p7, p0, Lcom/honeyspace/transition/i;->m:[Landroid/view/RemoteAnimationTarget;

    iput-object p8, p0, Lcom/honeyspace/transition/i;->n:[Landroid/view/RemoteAnimationTarget;

    iput-object p9, p0, Lcom/honeyspace/transition/i;->o:Landroid/graphics/Rect;

    iput-object p10, p0, Lcom/honeyspace/transition/i;->p:Landroid/graphics/Rect;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 10

    iget-object v0, p0, Lcom/honeyspace/transition/i;->e:Lcom/honeyspace/transition/ShellTransitionManager;

    iget-boolean v1, p0, Lcom/honeyspace/transition/i;->h:Z

    iget-boolean v2, p0, Lcom/honeyspace/transition/i;->i:Z

    iget-boolean v3, p0, Lcom/honeyspace/transition/i;->j:Z

    iget-object v4, p0, Lcom/honeyspace/transition/i;->k:Landroid/view/IRecentsAnimationController;

    iget-object v5, p0, Lcom/honeyspace/transition/i;->l:Lcom/honeyspace/sdk/transition/RecentsAnimation;

    iget-object v6, p0, Lcom/honeyspace/transition/i;->m:[Landroid/view/RemoteAnimationTarget;

    iget-object v7, p0, Lcom/honeyspace/transition/i;->n:[Landroid/view/RemoteAnimationTarget;

    iget-object v8, p0, Lcom/honeyspace/transition/i;->o:Landroid/graphics/Rect;

    iget-object v9, p0, Lcom/honeyspace/transition/i;->p:Landroid/graphics/Rect;

    invoke-static/range {v0 .. v9}, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1;->a(Lcom/honeyspace/transition/ShellTransitionManager;ZZZLandroid/view/IRecentsAnimationController;Lcom/honeyspace/sdk/transition/RecentsAnimation;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/Rect;Landroid/graphics/Rect;)V

    return-void
.end method
