.class public final Lhj/o0;
.super Lcom/honeyspace/common/ui/LongLongClickOperator;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;Landroid/view/View;)V
    .locals 1

    const-string v0, "viewModel"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/honeyspace/common/ui/LongLongClickOperator;-><init>(Lkotlinx/coroutines/CoroutineScope;)V

    const-string p1, "AppsEdge.ContainerDrag"

    iput-object p1, p0, Lhj/o0;->e:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lhj/o0;->e:Ljava/lang/String;

    return-object p0
.end method
