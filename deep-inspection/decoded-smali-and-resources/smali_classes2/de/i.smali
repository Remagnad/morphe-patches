.class public abstract Lde/i;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# static fields
.field public static final synthetic o:I


# instance fields
.field public final e:Lde/c;

.field public final h:Landroid/view/View;

.field public final i:Landroidx/databinding/ViewStubProxy;

.field public final j:Landroid/view/View;

.field public final k:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

.field public l:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

.field public m:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

.field public n:Lee/b;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Lde/c;Landroid/view/View;Landroidx/databinding/ViewStubProxy;Landroid/view/View;Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;)V
    .locals 1

    const/4 v0, 0x4

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Lde/i;->e:Lde/c;

    iput-object p4, p0, Lde/i;->h:Landroid/view/View;

    iput-object p5, p0, Lde/i;->i:Landroidx/databinding/ViewStubProxy;

    iput-object p6, p0, Lde/i;->j:Landroid/view/View;

    iput-object p7, p0, Lde/i;->k:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    return-void
.end method


# virtual methods
.method public abstract c(Lee/b;)V
.end method

.method public abstract d(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;)V
.end method

.method public abstract e(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;)V
.end method
