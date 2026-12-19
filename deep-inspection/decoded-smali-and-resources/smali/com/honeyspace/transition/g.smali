.class public final synthetic Lcom/honeyspace/transition/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:Lcom/honeyspace/transition/ShellTransitionManager;

.field public final synthetic h:Landroid/content/Intent;

.field public final synthetic i:Landroid/app/ActivityOptions;

.field public final synthetic j:Landroid/view/IRecentsAnimationRunner;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/transition/ShellTransitionManager;Landroid/content/Intent;Landroid/app/ActivityOptions;Landroid/view/IRecentsAnimationRunner;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/g;->e:Lcom/honeyspace/transition/ShellTransitionManager;

    iput-object p2, p0, Lcom/honeyspace/transition/g;->h:Landroid/content/Intent;

    iput-object p3, p0, Lcom/honeyspace/transition/g;->i:Landroid/app/ActivityOptions;

    iput-object p4, p0, Lcom/honeyspace/transition/g;->j:Landroid/view/IRecentsAnimationRunner;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/transition/g;->i:Landroid/app/ActivityOptions;

    iget-object v1, p0, Lcom/honeyspace/transition/g;->j:Landroid/view/IRecentsAnimationRunner;

    iget-object v2, p0, Lcom/honeyspace/transition/g;->e:Lcom/honeyspace/transition/ShellTransitionManager;

    iget-object p0, p0, Lcom/honeyspace/transition/g;->h:Landroid/content/Intent;

    invoke-static {v2, p0, v0, v1}, Lcom/honeyspace/transition/ShellTransitionManager;->h(Lcom/honeyspace/transition/ShellTransitionManager;Landroid/content/Intent;Landroid/app/ActivityOptions;Landroid/view/IRecentsAnimationRunner;)V

    return-void
.end method
