.class public abstract Lef/e0;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# instance fields
.field public final e:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListRecyclerView;

.field public final h:Landroidx/appcompat/widget/AppCompatTextView;

.field public final i:Lef/i0;

.field public final j:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/WidgetListContainer;

.field public k:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

.field public l:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListRecyclerView;Landroidx/appcompat/widget/AppCompatTextView;Lef/i0;Lcom/honeyspace/ui/honeypots/widgetlist/presentation/WidgetListContainer;)V
    .locals 1

    const/4 v0, 0x5

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Lef/e0;->e:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListRecyclerView;

    iput-object p4, p0, Lef/e0;->h:Landroidx/appcompat/widget/AppCompatTextView;

    iput-object p5, p0, Lef/e0;->i:Lef/i0;

    iput-object p6, p0, Lef/e0;->j:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/WidgetListContainer;

    return-void
.end method


# virtual methods
.method public abstract c(Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;)V
.end method
