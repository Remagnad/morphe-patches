.class public abstract Lef/c0;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# instance fields
.field public final e:Lef/i;

.field public final h:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;

.field public final i:Landroidx/core/widget/NestedScrollView;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Lef/i;Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;Landroidx/core/widget/NestedScrollView;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Lef/c0;->e:Lef/i;

    iput-object p4, p0, Lef/c0;->h:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;

    iput-object p5, p0, Lef/c0;->i:Landroidx/core/widget/NestedScrollView;

    return-void
.end method
