.class public abstract Lef/k;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# static fields
.field public static final synthetic p:I


# instance fields
.field public final e:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;

.field public final h:Landroid/widget/TextView;

.field public final i:Landroid/widget/ImageView;

.field public final j:Landroid/widget/TextView;

.field public final k:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;

.field public final l:Landroid/widget/TextView;

.field public m:Lcom/honeyspace/ui/common/widget/BaseData;

.field public n:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

.field public o:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;Landroid/widget/TextView;Landroid/widget/ImageView;Landroid/widget/TextView;Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;Landroid/widget/TextView;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Lef/k;->e:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;

    iput-object p4, p0, Lef/k;->h:Landroid/widget/TextView;

    iput-object p5, p0, Lef/k;->i:Landroid/widget/ImageView;

    iput-object p6, p0, Lef/k;->j:Landroid/widget/TextView;

    iput-object p7, p0, Lef/k;->k:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;

    iput-object p8, p0, Lef/k;->l:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;
    .locals 0

    iget-object p0, p0, Lef/k;->o:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;

    return-object p0
.end method

.method public abstract d(Lcom/honeyspace/ui/common/widget/BaseData;)V
.end method

.method public abstract e(Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;)V
.end method

.method public abstract f(Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;)V
.end method
