.class public abstract Lyd/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Landroid/view/View;

.field public final h:Lud/a;

.field public final i:Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

.field public final j:Lcom/honeyspace/ui/common/util/MultiValueAlpha;

.field public final k:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

.field public final l:Lyd/d;


# direct methods
.method public constructor <init>(Landroid/view/View;Lud/a;Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;)V
    .locals 3

    const-string v0, "binding"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskbarViewModel"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lyd/c;->e:Landroid/view/View;

    iput-object p2, p0, Lyd/c;->h:Lud/a;

    iput-object p3, p0, Lyd/c;->i:Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    new-instance p3, Lcom/honeyspace/ui/common/util/MultiValueAlpha;

    iget-object v0, p2, Lud/a;->k:Landroid/widget/FrameLayout;

    const-string v1, "binding.leftContextualButton"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x5

    invoke-direct {p3, v0, v1}, Lcom/honeyspace/ui/common/util/MultiValueAlpha;-><init>(Landroid/view/View;I)V

    new-instance p3, Lcom/honeyspace/ui/common/util/MultiValueAlpha;

    iget-object v0, p2, Lud/a;->q:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    const-string v2, "binding.taskBar"

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p3, v0, v1}, Lcom/honeyspace/ui/common/util/MultiValueAlpha;-><init>(Landroid/view/View;I)V

    new-instance p3, Lcom/honeyspace/ui/common/util/MultiValueAlpha;

    iget-object v0, p2, Lud/a;->m:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;

    const-string v2, "binding.navbarButtonContainer"

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p3, v0, v1}, Lcom/honeyspace/ui/common/util/MultiValueAlpha;-><init>(Landroid/view/View;I)V

    new-instance p3, Lcom/honeyspace/ui/common/util/MultiValueAlpha;

    iget-object v0, p2, Lud/a;->n:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;

    const-string v2, "binding.navbarGestureContainer"

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p3, v0, v1}, Lcom/honeyspace/ui/common/util/MultiValueAlpha;-><init>(Landroid/view/View;I)V

    iput-object p3, p0, Lyd/c;->j:Lcom/honeyspace/ui/common/util/MultiValueAlpha;

    new-instance p3, Lcom/honeyspace/ui/common/util/MultiValueAlpha;

    iget-object p2, p2, Lud/a;->o:Landroid/widget/FrameLayout;

    const-string v0, "binding.rightContextualButton"

    invoke-static {p2, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p3, p2, v1}, Lcom/honeyspace/ui/common/util/MultiValueAlpha;-><init>(Landroid/view/View;I)V

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    const-string p3, "root.context"

    invoke-static {p2, p3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p2

    const-class p3, Lcom/honeyspace/common/di/HoneyGeneratedComponentManagerEntryPoint;

    invoke-static {p2, p3}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/honeyspace/common/di/HoneyGeneratedComponentManagerEntryPoint;

    invoke-interface {p2}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManagerEntryPoint;->getHoneySpaceComponent()Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    move-result-object p2

    iput-object p2, p0, Lyd/c;->k:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/Display;->getDisplayId()I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-interface {p2, p1}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;->generatedComponent(I)Ljava/lang/Object;

    move-result-object p1

    const-class p2, Lyd/d;

    invoke-static {p1, p2}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    const-string p2, "get(\n        generatedCo\u2026ryPoint::class.java\n    )"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lyd/d;

    iput-object p1, p0, Lyd/c;->l:Lyd/d;

    return-void
.end method


# virtual methods
.method public final a()Lcom/honeyspace/ui/common/tips/TaskbarStashTips;
    .locals 0

    iget-object p0, p0, Lyd/c;->l:Lyd/d;

    check-cast p0, Lgl/q;

    iget-object p0, p0, Lgl/q;->F1:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;

    return-object p0
.end method

.method public abstract b()V
.end method
