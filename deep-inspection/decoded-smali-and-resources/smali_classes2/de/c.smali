.class public abstract Lde/c;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# instance fields
.field public final e:Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;

.field public h:Ljava/time/Duration;

.field public i:Ljava/lang/String;

.field public j:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

.field public k:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;)V
    .locals 1

    const/4 v0, 0x2

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Lde/c;->e:Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;

    return-void
.end method


# virtual methods
.method public abstract c(Ljava/time/Duration;)V
.end method

.method public abstract d(Ljava/lang/String;)V
.end method

.method public abstract e(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;)V
.end method

.method public abstract f(Ljava/lang/Integer;)V
.end method
