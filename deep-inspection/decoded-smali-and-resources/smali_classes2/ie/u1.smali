.class public final Lie/u1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;)V
    .locals 0

    iput-object p1, p0, Lie/u1;->e:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 1

    iget-object p0, p0, Lie/u1;->e:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getViewModel()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    move-result-object p0

    if-eqz p0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->o:Lcom/honeyspace/recents/OverviewEventHandler;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/honeyspace/recents/OverviewEventHandler;->updateFullscreenProgress(Lsf/c;)V

    :cond_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
