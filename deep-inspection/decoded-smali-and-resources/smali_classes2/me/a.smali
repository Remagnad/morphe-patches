.class public final Lme/a;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;)V
    .locals 0

    iput-object p1, p0, Lme/a;->e:Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    const-string v0, "it"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lme/a;->e:Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->z:Landroid/graphics/Point;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getTaskViewCoordinate()Landroid/graphics/RectF;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    float-to-int v1, v1

    iput v1, v0, Landroid/graphics/Point;->x:I

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getTaskViewCoordinate()Landroid/graphics/RectF;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result p1

    float-to-int p1, p1

    iput p1, v0, Landroid/graphics/Point;->y:I

    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->w:Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getTaskViewCoordinate()Landroid/graphics/RectF;

    move-result-object p1

    iget p1, p1, Landroid/graphics/RectF;->left:F

    float-to-int p1, p1

    iput p1, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->A:I

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->u0()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
