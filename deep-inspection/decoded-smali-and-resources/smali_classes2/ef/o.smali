.class public abstract Lef/o;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# static fields
.field public static final synthetic k:I


# instance fields
.field public final e:Lef/i;

.field public final h:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;

.field public i:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;

.field public j:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Lef/i;Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Lef/o;->e:Lef/i;

    iput-object p4, p0, Lef/o;->h:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;

    return-void
.end method


# virtual methods
.method public abstract c(Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;)V
.end method
