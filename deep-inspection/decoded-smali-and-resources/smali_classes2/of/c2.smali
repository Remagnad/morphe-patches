.class public final Lof/c2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# instance fields
.field public final synthetic e:Z

.field public final synthetic h:Lof/n2;

.field public final synthetic i:Lan/c;


# direct methods
.method public constructor <init>(ZLof/n2;Lan/c;)V
    .locals 0

    iput-boolean p1, p0, Lof/c2;->e:Z

    iput-object p2, p0, Lof/c2;->h:Lof/n2;

    iput-object p3, p0, Lof/c2;->i:Lan/c;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationEnd(Landroid/animation/Animator;Z)V
    .locals 4

    const-string p2, "animation"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean p1, p0, Lof/c2;->e:Z

    iget-object p2, p0, Lof/c2;->h:Lof/n2;

    if-eqz p1, :cond_4

    iget-object p1, p2, Lof/n2;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-virtual {p1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->N()Lcom/honeyspace/sdk/HoneyState;

    move-result-object p1

    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$Grid;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Grid;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    iget-object v0, p2, Lof/n2;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    iget-boolean p1, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->h1:Z

    if-nez p1, :cond_1

    iget-object p0, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->i1:Lum/a;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_0
    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->i1:Lum/a;

    goto :goto_3

    :cond_1
    iget-object p0, p0, Lof/c2;->i:Lan/c;

    iget p1, p0, Lan/a;->e:I

    iget p0, p0, Lan/a;->h:I

    if-gt p1, p0, :cond_5

    :goto_0
    invoke-virtual {v0, p1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Y(I)I

    move-result v2

    invoke-virtual {p2, v2}, Lof/n2;->q(I)Lkf/k;

    move-result-object v2

    if-eqz v2, :cond_2

    iget-object v2, v2, Lkf/k;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    goto :goto_1

    :cond_2
    move-object v2, v1

    :goto_1
    if-nez v2, :cond_3

    goto :goto_2

    :cond_3
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v2, v3}, Landroid/view/View;->setAlpha(F)V

    :goto_2
    if-eq p1, p0, :cond_5

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_4
    iget-object p0, p2, Lof/n2;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->f1:Landroidx/databinding/ObservableInt;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroidx/databinding/ObservableInt;->set(I)V

    :cond_5
    :goto_3
    return-void
.end method
