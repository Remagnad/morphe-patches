.class public final Lpf/h0;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;I)V
    .locals 0

    iput p2, p0, Lpf/h0;->e:I

    iput-object p1, p0, Lpf/h0;->h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lpf/h0;->e:I

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_3

    .line 1
    :pswitch_0
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    check-cast p2, Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-virtual {p0, p1, p2}, Lpf/h0;->invoke(ILcom/honeyspace/sdk/source/entity/IconItem;)V

    return-object v0

    .line 2
    :pswitch_1
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    check-cast p2, Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-virtual {p0, p1, p2}, Lpf/h0;->invoke(ILcom/honeyspace/sdk/source/entity/IconItem;)V

    return-object v0

    .line 3
    :pswitch_2
    check-cast p1, Lcom/honeyspace/sdk/source/entity/AppItem;

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    const-string v1, "appItem"

    .line 4
    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5
    iget-object p0, p0, Lpf/h0;->h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    if-eqz p2, :cond_3

    .line 6
    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->f0:Landroidx/databinding/ObservableArrayList;

    .line 7
    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Llf/i0;

    .line 8
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getId()I

    move-result v3

    invoke-virtual {v2}, Llf/i0;->getId()I

    move-result v2

    if-ne v3, v2, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_0

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    check-cast v1, Llf/i0;

    if-eqz v1, :cond_4

    .line 9
    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    .line 10
    invoke-virtual {p1, v1}, Landroidx/databinding/ObservableArrayList;->remove(Ljava/lang/Object;)Z

    .line 11
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    check-cast p0, Ljf/q;

    const-string p1, "remove promise item when package add"

    invoke-virtual {p0, v1, p1}, Ljf/q;->i(Llf/i0;Ljava/lang/String;)V

    goto :goto_2

    .line 12
    :cond_3
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->t:Lcom/honeyspace/sdk/database/HoneyDataSource;

    .line 13
    invoke-virtual {p1, p0}, Lcom/honeyspace/sdk/source/entity/AppItem;->updatePromiseItem(Lcom/honeyspace/sdk/database/HoneyDataSource;)V

    :cond_4
    :goto_2
    return-object v0

    .line 14
    :pswitch_3
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    check-cast p2, Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-virtual {p0, p1, p2}, Lpf/h0;->invoke(ILcom/honeyspace/sdk/source/entity/IconItem;)V

    return-object v0

    .line 15
    :pswitch_4
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    check-cast p2, Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-virtual {p0, p1, p2}, Lpf/h0;->invoke(ILcom/honeyspace/sdk/source/entity/IconItem;)V

    return-object v0

    .line 16
    :pswitch_5
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    check-cast p2, Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-virtual {p0, p1, p2}, Lpf/h0;->invoke(ILcom/honeyspace/sdk/source/entity/IconItem;)V

    return-object v0

    .line 17
    :pswitch_6
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    check-cast p2, Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-virtual {p0, p1, p2}, Lpf/h0;->invoke(ILcom/honeyspace/sdk/source/entity/IconItem;)V

    return-object v0

    .line 18
    :pswitch_7
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    check-cast p2, Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-virtual {p0, p1, p2}, Lpf/h0;->invoke(ILcom/honeyspace/sdk/source/entity/IconItem;)V

    return-object v0

    .line 19
    :goto_3
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    check-cast p2, Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-virtual {p0, p1, p2}, Lpf/h0;->invoke(ILcom/honeyspace/sdk/source/entity/IconItem;)V

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(ILcom/honeyspace/sdk/source/entity/IconItem;)V
    .locals 3

    iget v0, p0, Lpf/h0;->e:I

    const/4 v1, 0x4

    const/4 v2, 0x0

    iget-object p0, p0, Lpf/h0;->h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    .line 20
    :pswitch_1
    invoke-static {p0, p1, p2, v2, v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->A0(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;ILcom/honeyspace/sdk/source/entity/IconItem;ZI)V

    return-void

    .line 21
    :pswitch_2
    invoke-static {p0, p1, p2, v2, v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->A0(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;ILcom/honeyspace/sdk/source/entity/IconItem;ZI)V

    return-void

    .line 22
    :pswitch_3
    invoke-static {p0, p1, p2, v2, v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->A0(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;ILcom/honeyspace/sdk/source/entity/IconItem;ZI)V

    return-void

    .line 23
    :pswitch_4
    invoke-static {p0, p1, p2, v2, v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->A0(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;ILcom/honeyspace/sdk/source/entity/IconItem;ZI)V

    return-void

    .line 24
    :pswitch_5
    invoke-static {p0, p1, p2, v2, v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->A0(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;ILcom/honeyspace/sdk/source/entity/IconItem;ZI)V

    return-void

    .line 25
    :pswitch_6
    invoke-static {p0, p1, p2, v2, v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->A0(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;ILcom/honeyspace/sdk/source/entity/IconItem;ZI)V

    return-void

    .line 26
    :pswitch_7
    invoke-static {p0, p1, p2, v2, v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->A0(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;ILcom/honeyspace/sdk/source/entity/IconItem;ZI)V

    return-void

    .line 27
    :goto_0
    invoke-static {p0, p1, p2, v2, v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->A0(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;ILcom/honeyspace/sdk/source/entity/IconItem;ZI)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
