.class public final synthetic Lcom/honeyspace/transition/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:Lcom/honeyspace/transition/ShellTransitionManager;

.field public final synthetic h:Lcom/honeyspace/sdk/transition/ShellTransition$Info;

.field public final synthetic i:Lcom/honeyspace/sdk/source/entity/ShortcutItem;

.field public final synthetic j:Z


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/transition/ShellTransitionManager;Lcom/honeyspace/sdk/transition/ShellTransition$Info;Lcom/honeyspace/sdk/source/entity/ShortcutItem;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/d;->e:Lcom/honeyspace/transition/ShellTransitionManager;

    iput-object p2, p0, Lcom/honeyspace/transition/d;->h:Lcom/honeyspace/sdk/transition/ShellTransition$Info;

    iput-object p3, p0, Lcom/honeyspace/transition/d;->i:Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    iput-boolean p4, p0, Lcom/honeyspace/transition/d;->j:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/transition/d;->i:Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    iget-boolean v1, p0, Lcom/honeyspace/transition/d;->j:Z

    iget-object v2, p0, Lcom/honeyspace/transition/d;->e:Lcom/honeyspace/transition/ShellTransitionManager;

    iget-object p0, p0, Lcom/honeyspace/transition/d;->h:Lcom/honeyspace/sdk/transition/ShellTransition$Info;

    invoke-static {v2, p0, v0, v1}, Lcom/honeyspace/transition/ShellTransitionManager;->f(Lcom/honeyspace/transition/ShellTransitionManager;Lcom/honeyspace/sdk/transition/ShellTransition$Info;Lcom/honeyspace/sdk/source/entity/ShortcutItem;Z)V

    return-void
.end method
