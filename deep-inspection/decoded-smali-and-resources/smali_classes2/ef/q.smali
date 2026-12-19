.class public abstract Lef/q;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# static fields
.field public static final synthetic p:I


# instance fields
.field public final e:Lef/s;

.field public final h:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListHeaderContainer;

.field public final i:Landroid/view/View;

.field public final j:Lef/u;

.field public final k:Lef/w;

.field public final l:Lef/a0;

.field public final m:Lef/y;

.field public n:Lcom/honeyspace/ui/common/widget/WidgetListData;

.field public o:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Lef/s;Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListHeaderContainer;Landroid/view/View;Lef/u;Lef/w;Lef/a0;Lef/y;)V
    .locals 1

    const/4 v0, 0x5

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Lef/q;->e:Lef/s;

    iput-object p4, p0, Lef/q;->h:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListHeaderContainer;

    iput-object p5, p0, Lef/q;->i:Landroid/view/View;

    iput-object p6, p0, Lef/q;->j:Lef/u;

    iput-object p7, p0, Lef/q;->k:Lef/w;

    iput-object p8, p0, Lef/q;->l:Lef/a0;

    iput-object p9, p0, Lef/q;->m:Lef/y;

    return-void
.end method


# virtual methods
.method public abstract c(Lcom/honeyspace/ui/common/widget/WidgetListData;)V
.end method

.method public abstract d(Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;)V
.end method
