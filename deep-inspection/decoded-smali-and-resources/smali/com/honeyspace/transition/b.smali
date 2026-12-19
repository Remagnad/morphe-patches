.class public final synthetic Lcom/honeyspace/transition/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:Lcom/honeyspace/transition/ShellAnimationRunner;

.field public final synthetic h:I

.field public final synthetic i:[Landroid/view/RemoteAnimationTarget;

.field public final synthetic j:[Landroid/view/RemoteAnimationTarget;

.field public final synthetic k:[Landroid/view/RemoteAnimationTarget;

.field public final synthetic l:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/transition/ShellAnimationRunner;I[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Ljava/lang/Runnable;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/b;->e:Lcom/honeyspace/transition/ShellAnimationRunner;

    iput p2, p0, Lcom/honeyspace/transition/b;->h:I

    iput-object p3, p0, Lcom/honeyspace/transition/b;->i:[Landroid/view/RemoteAnimationTarget;

    iput-object p4, p0, Lcom/honeyspace/transition/b;->j:[Landroid/view/RemoteAnimationTarget;

    iput-object p5, p0, Lcom/honeyspace/transition/b;->k:[Landroid/view/RemoteAnimationTarget;

    iput-object p6, p0, Lcom/honeyspace/transition/b;->l:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/transition/b;->e:Lcom/honeyspace/transition/ShellAnimationRunner;

    iget v1, p0, Lcom/honeyspace/transition/b;->h:I

    iget-object v2, p0, Lcom/honeyspace/transition/b;->i:[Landroid/view/RemoteAnimationTarget;

    iget-object v3, p0, Lcom/honeyspace/transition/b;->j:[Landroid/view/RemoteAnimationTarget;

    iget-object v4, p0, Lcom/honeyspace/transition/b;->k:[Landroid/view/RemoteAnimationTarget;

    iget-object v5, p0, Lcom/honeyspace/transition/b;->l:Ljava/lang/Runnable;

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/transition/ShellAnimationRunner;->d(Lcom/honeyspace/transition/ShellAnimationRunner;I[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Ljava/lang/Runnable;)V

    return-void
.end method
