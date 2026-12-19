.class public abstract Lef/g;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# instance fields
.field public final e:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/AddWidgetView;

.field public final h:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

.field public final i:Landroid/widget/LinearLayout;

.field public final j:Landroid/widget/FrameLayout;

.field public final k:Lef/c;

.field public final l:Lef/e;

.field public m:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

.field public n:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Lcom/honeyspace/ui/honeypots/widgetlist/presentation/AddWidgetView;Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/widget/LinearLayout;Landroid/widget/FrameLayout;Lef/c;Lef/e;)V
    .locals 1

    const/4 v0, 0x4

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Lef/g;->e:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/AddWidgetView;

    iput-object p4, p0, Lef/g;->h:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    iput-object p5, p0, Lef/g;->i:Landroid/widget/LinearLayout;

    iput-object p6, p0, Lef/g;->j:Landroid/widget/FrameLayout;

    iput-object p7, p0, Lef/g;->k:Lef/c;

    iput-object p8, p0, Lef/g;->l:Lef/e;

    return-void
.end method


# virtual methods
.method public abstract c(Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;)V
.end method
