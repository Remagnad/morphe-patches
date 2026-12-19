.class public final Leb/b2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/f;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Leb/b2;->e:I

    iput-object p2, p0, Leb/b2;->h:Ljava/lang/Object;

    const/4 p1, 0x3

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Leb/b2;->e:I

    const-string v2, "item"

    iget-object p0, p0, Leb/b2;->h:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p1, Landroid/view/View;

    check-cast p2, Lcom/honeyspace/sdk/source/entity/IconItem;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    const-string v1, "v"

    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Leb/r2;

    iget-object p0, p0, Leb/r2;->e:Lhb/i0;

    invoke-virtual {p0, p3, p1, p2}, Lhb/i0;->e1(ILandroid/view/View;Lcom/honeyspace/sdk/source/entity/IconItem;)V

    return-object v0

    :pswitch_1
    check-cast p1, Landroid/view/View;

    check-cast p2, Lcom/honeyspace/sdk/source/entity/IconItem;

    check-cast p3, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "info"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Leb/m2;

    invoke-static {p0, p1, p2, p3, p0}, Leb/m2;->a(Leb/m2;Landroid/view/View;Lcom/honeyspace/sdk/source/entity/IconItem;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Leb/m2;)V

    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0

    :goto_0
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    check-cast p3, Lum/a;

    if-eqz p3, :cond_0

    move-object v1, p0

    check-cast v1, Lkf/m;

    iget-object v1, v1, Lkf/m;->j:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;

    invoke-virtual {v1, p3}, Lcom/honeyspace/ui/common/FastRecyclerView;->addCallbackOnEndTransitionCancellable(Lum/a;)V

    :cond_0
    if-eqz p2, :cond_1

    move-object p2, p0

    check-cast p2, Lkf/m;

    iget-object p2, p2, Lkf/m;->j:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/FastRecyclerView;->setCurrentPageCallback()V

    :cond_1
    check-cast p0, Lkf/m;

    iget-object p0, p0, Lkf/m;->j:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->snapToPage(I)V

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
