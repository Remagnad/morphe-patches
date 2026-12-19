.class public abstract Lef/c;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# instance fields
.field public final e:Lef/s;

.field public final h:Lef/u;

.field public final i:Lef/w;

.field public j:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Lef/s;Lef/u;Lef/w;)V
    .locals 1

    const/4 v0, 0x3

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Lef/c;->e:Lef/s;

    iput-object p4, p0, Lef/c;->h:Lef/u;

    iput-object p5, p0, Lef/c;->i:Lef/w;

    return-void
.end method


# virtual methods
.method public abstract c(Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;)V
.end method
