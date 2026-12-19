.class public final synthetic Lcom/honeyspace/transition/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:Lcom/honeyspace/transition/ShellTransitionManager;

.field public final synthetic h:Z

.field public final synthetic i:Z

.field public final synthetic j:I

.field public final synthetic k:Landroid/content/Intent;

.field public final synthetic l:Lcom/honeyspace/sdk/transition/RecentsAnimation;

.field public final synthetic m:Z


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/transition/ShellTransitionManager;ZZILandroid/content/Intent;Lcom/honeyspace/sdk/transition/RecentsAnimation;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/f;->e:Lcom/honeyspace/transition/ShellTransitionManager;

    iput-boolean p2, p0, Lcom/honeyspace/transition/f;->h:Z

    iput-boolean p3, p0, Lcom/honeyspace/transition/f;->i:Z

    iput p4, p0, Lcom/honeyspace/transition/f;->j:I

    iput-object p5, p0, Lcom/honeyspace/transition/f;->k:Landroid/content/Intent;

    iput-object p6, p0, Lcom/honeyspace/transition/f;->l:Lcom/honeyspace/sdk/transition/RecentsAnimation;

    iput-boolean p7, p0, Lcom/honeyspace/transition/f;->m:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    iget-object v0, p0, Lcom/honeyspace/transition/f;->e:Lcom/honeyspace/transition/ShellTransitionManager;

    iget-boolean v1, p0, Lcom/honeyspace/transition/f;->h:Z

    iget-boolean v2, p0, Lcom/honeyspace/transition/f;->i:Z

    iget v3, p0, Lcom/honeyspace/transition/f;->j:I

    iget-object v4, p0, Lcom/honeyspace/transition/f;->k:Landroid/content/Intent;

    iget-object v5, p0, Lcom/honeyspace/transition/f;->l:Lcom/honeyspace/sdk/transition/RecentsAnimation;

    iget-boolean v6, p0, Lcom/honeyspace/transition/f;->m:Z

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/transition/ShellTransitionManager;->a(Lcom/honeyspace/transition/ShellTransitionManager;ZZILandroid/content/Intent;Lcom/honeyspace/sdk/transition/RecentsAnimation;Z)V

    return-void
.end method
