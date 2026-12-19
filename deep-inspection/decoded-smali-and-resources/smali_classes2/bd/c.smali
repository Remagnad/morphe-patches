.class public abstract Lbd/c;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# instance fields
.field public final e:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;

.field public final h:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;

.field public final i:Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;

.field public j:Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

.field public k:Lcom/honeyspace/ui/common/FastRecyclerViewModel;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;)V
    .locals 1

    const/4 v0, 0x2

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Lbd/c;->e:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;

    iput-object p4, p0, Lbd/c;->h:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;

    iput-object p5, p0, Lbd/c;->i:Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;

    return-void
.end method


# virtual methods
.method public abstract c(Lcom/honeyspace/ui/common/FastRecyclerViewModel;)V
.end method

.method public abstract d(Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;)V
.end method
