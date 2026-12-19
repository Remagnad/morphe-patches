.class public final Lka/d1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lka/y1;


# direct methods
.method public synthetic constructor <init>(Lka/y1;I)V
    .locals 0

    iput p2, p0, Lka/d1;->e:I

    iput-object p1, p0, Lka/d1;->h:Lka/y1;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final bridge synthetic invoke()Ljava/lang/Object;
    .locals 2

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lka/d1;->e:I

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 24
    :pswitch_0
    invoke-virtual {p0}, Lka/d1;->invoke()V

    return-object v0

    .line 25
    :pswitch_1
    invoke-virtual {p0}, Lka/d1;->invoke()V

    return-object v0

    .line 26
    :pswitch_2
    invoke-virtual {p0}, Lka/d1;->invoke()V

    return-object v0

    .line 27
    :pswitch_3
    invoke-virtual {p0}, Lka/d1;->invoke()V

    return-object v0

    .line 28
    :pswitch_4
    invoke-virtual {p0}, Lka/d1;->invoke()V

    return-object v0

    .line 29
    :goto_0
    invoke-virtual {p0}, Lka/d1;->invoke()V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()V
    .locals 4

    const/4 v0, 0x0

    iget v1, p0, Lka/d1;->e:I

    iget-object p0, p0, Lka/d1;->h:Lka/y1;

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object p0

    .line 2
    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->t()V

    return-void

    .line 3
    :pswitch_1
    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object p0

    .line 4
    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->v()V

    return-void

    .line 5
    :pswitch_2
    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object p0

    const/4 v0, 0x1

    .line 6
    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->D0(Z)V

    return-void

    .line 7
    :pswitch_3
    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object p0

    .line 8
    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->h0:Lma/c;

    .line 9
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->C:Landroidx/databinding/ObservableArrayList;

    invoke-static {p0}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->L(Ljava/util/ArrayList;)Ljava/util/List;

    move-result-object p0

    invoke-interface {v0, p0}, Lma/c;->m(Ljava/util/List;)V

    return-void

    .line 10
    :pswitch_4
    iget-object p0, p0, Lka/y1;->v:Lga/c;

    if-eqz p0, :cond_0

    .line 11
    new-instance v0, Lcom/honeyspace/ui/common/widget/a;

    const/4 v1, 0x2

    iget-object p0, p0, Lga/c;->h:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;

    invoke-direct {v0, v1, p0}, Lcom/honeyspace/ui/common/widget/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_0
    const-string p0, "applistContainerBinding"

    .line 12
    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    .line 13
    :goto_0
    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v1

    .line 14
    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->u()V

    .line 15
    iget-object v1, p0, Lka/y1;->A:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;

    const-string v2, "applistFastRecyclerView"

    if-eqz v1, :cond_2

    .line 16
    invoke-virtual {v1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getCurrentPage()I

    move-result v1

    .line 17
    iget-object v3, p0, Lka/y1;->A:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;

    if-eqz v3, :cond_1

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    .line 18
    iget v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->W1:I

    const/4 v2, 0x0

    .line 19
    invoke-virtual {v3, v0, v2}, Lcom/honeyspace/ui/common/FastRecyclerView;->snapToPage(II)V

    .line 20
    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object p0

    .line 21
    iput v1, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->W1:I

    return-void

    .line 22
    :cond_1
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    .line 23
    :cond_2
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
