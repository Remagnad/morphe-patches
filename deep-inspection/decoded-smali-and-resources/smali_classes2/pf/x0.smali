.class public final Lpf/x0;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

.field public final synthetic h:I

.field public final synthetic i:Landroid/graphics/Point;

.field public final synthetic j:Landroid/graphics/Point;

.field public final synthetic k:Landroid/graphics/Point;

.field public final synthetic l:Lkotlin/jvm/internal/v;

.field public final synthetic m:Lcom/honeyspace/ui/common/drag/DragItem;

.field public final synthetic n:I


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;ILandroid/graphics/Point;Landroid/graphics/Point;Landroid/graphics/Point;Lkotlin/jvm/internal/v;Lcom/honeyspace/ui/common/drag/DragItem;I)V
    .locals 0

    iput-object p1, p0, Lpf/x0;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iput p2, p0, Lpf/x0;->h:I

    iput-object p3, p0, Lpf/x0;->i:Landroid/graphics/Point;

    iput-object p4, p0, Lpf/x0;->j:Landroid/graphics/Point;

    iput-object p5, p0, Lpf/x0;->k:Landroid/graphics/Point;

    iput-object p6, p0, Lpf/x0;->l:Lkotlin/jvm/internal/v;

    iput-object p7, p0, Lpf/x0;->m:Lcom/honeyspace/ui/common/drag/DragItem;

    iput p8, p0, Lpf/x0;->n:I

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    check-cast p1, Llf/i0;

    const-string v0, "it"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x2

    new-array v0, v0, [I

    iget-object v1, p0, Lpf/x0;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iget v3, p0, Lpf/x0;->h:I

    iget-object v2, p0, Lpf/x0;->i:Landroid/graphics/Point;

    iget v4, v2, Landroid/graphics/Point;->x:I

    iget v5, v2, Landroid/graphics/Point;->y:I

    iget-object v10, p0, Lpf/x0;->j:Landroid/graphics/Point;

    iget v6, v10, Landroid/graphics/Point;->x:I

    iget v7, v10, Landroid/graphics/Point;->y:I

    iget-object v8, p0, Lpf/x0;->k:Landroid/graphics/Point;

    const/4 v9, 0x1

    move-object v2, v0

    invoke-virtual/range {v1 .. v9}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Q([IIIIIILandroid/graphics/Point;Z)Z

    move-result v1

    iget-object v2, p0, Lpf/x0;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iget-object v3, p0, Lpf/x0;->l:Lkotlin/jvm/internal/v;

    if-eqz v1, :cond_2

    const/4 v1, 0x1

    iput-boolean v1, v3, Lkotlin/jvm/internal/v;->e:Z

    new-instance v3, Landroid/graphics/Point;

    const/4 v4, 0x0

    aget v4, v0, v4

    aget v0, v0, v1

    invoke-direct {v3, v4, v0}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v0, v3, Landroid/graphics/Point;->x:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    iget v4, v3, Landroid/graphics/Point;->y:I

    if-eq v4, v1, :cond_1

    invoke-virtual {p1, v0}, Llf/i0;->g(I)V

    iget v0, v3, Landroid/graphics/Point;->y:I

    invoke-virtual {p1, v0}, Llf/i0;->h(I)V

    instance-of v0, p1, Lcom/honeyspace/sdk/source/entity/SpannableItem;

    if-eqz v0, :cond_0

    iget v0, v10, Landroid/graphics/Point;->x:I

    invoke-virtual {p1, v0}, Llf/i0;->setSpanX(I)V

    iget v0, v10, Landroid/graphics/Point;->y:I

    invoke-virtual {p1, v0}, Llf/i0;->setSpanY(I)V

    :cond_0
    iget p0, p0, Lpf/x0;->h:I

    invoke-virtual {p1, p0}, Llf/i0;->f(I)V

    invoke-virtual {p1}, Llf/i0;->d()I

    move-result p0

    invoke-virtual {p1}, Llf/i0;->e()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "add drop item to items to "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ", "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_1
    iget-object p0, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Z0:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {p0, p1}, Landroidx/databinding/ObservableArrayList;->add(Ljava/lang/Object;)Z

    iget-object p0, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    check-cast p0, Ljf/q;

    invoke-virtual {p0, p1}, Ljf/q;->D(Llf/i0;)V

    goto :goto_0

    :cond_2
    iget-boolean p1, v3, Lkotlin/jvm/internal/v;->e:Z

    if-eqz p1, :cond_3

    iget-object p1, p0, Lpf/x0;->m:Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object p1

    invoke-static {p1}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    iget v4, p0, Lpf/x0;->n:I

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x78

    invoke-static/range {v2 .. v9}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->w(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Ljava/util/List;IZZLum/f;Ljava/lang/String;I)Llf/i0;

    goto :goto_0

    :cond_3
    invoke-static {v2}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->l(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;)V

    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
