.class public final Lka/l;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# instance fields
.field public final synthetic e:Lka/q;

.field public final synthetic h:Ljava/util/List;

.field public final synthetic i:Z

.field public final synthetic j:Z

.field public final synthetic k:Z

.field public final synthetic l:Lum/a;


# direct methods
.method public constructor <init>(Lka/q;Ljava/util/List;ZZZLum/a;)V
    .locals 0

    iput-object p1, p0, Lka/l;->e:Lka/q;

    iput-object p2, p0, Lka/l;->h:Ljava/util/List;

    iput-boolean p3, p0, Lka/l;->i:Z

    iput-boolean p4, p0, Lka/l;->j:Z

    iput-boolean p5, p0, Lka/l;->k:Z

    iput-object p6, p0, Lka/l;->l:Lum/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public final onAnimationEnd(Landroid/animation/Animator;)V
    .locals 7

    const-string v0, "animator"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lka/l;->e:Lka/q;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lka/l;->h:Ljava/util/List;

    iget-boolean v1, p0, Lka/l;->i:Z

    invoke-static {v0, v1}, Lka/q;->s(Ljava/util/List;Z)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Lka/q;->t(Ljava/util/List;)V

    iget-boolean v0, p0, Lka/l;->j:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lka/q;->h()V

    :cond_0
    iget-boolean v0, p0, Lka/l;->k:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    iget-object p1, p1, Lka/q;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    iput-boolean v0, p1, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->P1:Z

    invoke-static {p1}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lma/t;

    const/4 v0, 0x0

    invoke-direct {v4, p1, v0}, Lma/t;-><init>(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    iput-object v0, p1, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->R1:Lkotlinx/coroutines/Job;

    :cond_1
    iget-object p0, p0, Lka/l;->l:Lum/a;

    if-eqz p0, :cond_2

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_2
    return-void
.end method

.method public final onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public final onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method
