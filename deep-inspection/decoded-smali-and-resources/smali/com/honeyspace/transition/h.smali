.class public final synthetic Lcom/honeyspace/transition/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:Lcom/honeyspace/transition/ShellTransitionManager;

.field public final synthetic h:Landroid/content/ComponentName;

.field public final synthetic i:Z

.field public final synthetic j:Landroid/app/Activity;

.field public final synthetic k:[Landroid/view/RemoteAnimationTarget;

.field public final synthetic l:[Landroid/view/RemoteAnimationTarget;

.field public final synthetic m:[Landroid/view/RemoteAnimationTarget;

.field public final synthetic n:Landroid/graphics/RectF;

.field public final synthetic o:F

.field public final synthetic p:Landroid/graphics/RectF;

.field public final synthetic q:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/transition/ShellTransitionManager;Landroid/content/ComponentName;ZLandroid/app/Activity;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;FLandroid/graphics/RectF;Ljava/lang/Runnable;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/h;->e:Lcom/honeyspace/transition/ShellTransitionManager;

    iput-object p2, p0, Lcom/honeyspace/transition/h;->h:Landroid/content/ComponentName;

    iput-boolean p3, p0, Lcom/honeyspace/transition/h;->i:Z

    iput-object p4, p0, Lcom/honeyspace/transition/h;->j:Landroid/app/Activity;

    iput-object p5, p0, Lcom/honeyspace/transition/h;->k:[Landroid/view/RemoteAnimationTarget;

    iput-object p6, p0, Lcom/honeyspace/transition/h;->l:[Landroid/view/RemoteAnimationTarget;

    iput-object p7, p0, Lcom/honeyspace/transition/h;->m:[Landroid/view/RemoteAnimationTarget;

    iput-object p8, p0, Lcom/honeyspace/transition/h;->n:Landroid/graphics/RectF;

    iput p9, p0, Lcom/honeyspace/transition/h;->o:F

    iput-object p10, p0, Lcom/honeyspace/transition/h;->p:Landroid/graphics/RectF;

    iput-object p11, p0, Lcom/honeyspace/transition/h;->q:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 11

    iget-object v0, p0, Lcom/honeyspace/transition/h;->e:Lcom/honeyspace/transition/ShellTransitionManager;

    iget-object v1, p0, Lcom/honeyspace/transition/h;->h:Landroid/content/ComponentName;

    iget-boolean v2, p0, Lcom/honeyspace/transition/h;->i:Z

    iget-object v3, p0, Lcom/honeyspace/transition/h;->j:Landroid/app/Activity;

    iget-object v4, p0, Lcom/honeyspace/transition/h;->k:[Landroid/view/RemoteAnimationTarget;

    iget-object v5, p0, Lcom/honeyspace/transition/h;->l:[Landroid/view/RemoteAnimationTarget;

    iget-object v6, p0, Lcom/honeyspace/transition/h;->m:[Landroid/view/RemoteAnimationTarget;

    iget-object v7, p0, Lcom/honeyspace/transition/h;->n:Landroid/graphics/RectF;

    iget v8, p0, Lcom/honeyspace/transition/h;->o:F

    iget-object v9, p0, Lcom/honeyspace/transition/h;->p:Landroid/graphics/RectF;

    iget-object v10, p0, Lcom/honeyspace/transition/h;->q:Ljava/lang/Runnable;

    invoke-static/range {v0 .. v10}, Lcom/honeyspace/transition/ShellTransitionManager;->k(Lcom/honeyspace/transition/ShellTransitionManager;Landroid/content/ComponentName;ZLandroid/app/Activity;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;FLandroid/graphics/RectF;Ljava/lang/Runnable;)V

    return-void
.end method
