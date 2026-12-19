.class public abstract Lde/k;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# instance fields
.field public final e:Lde/a;

.field public final h:Lde/e;

.field public final i:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;

.field public j:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Lde/a;Lde/e;Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;)V
    .locals 1

    const/16 v0, 0x9

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Lde/k;->e:Lde/a;

    iput-object p4, p0, Lde/k;->h:Lde/e;

    iput-object p5, p0, Lde/k;->i:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;

    return-void
.end method


# virtual methods
.method public abstract c(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;)V
.end method
