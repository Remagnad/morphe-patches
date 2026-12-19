.class public final Leb/h;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Leb/o0;


# direct methods
.method public synthetic constructor <init>(Leb/o0;I)V
    .locals 0

    iput p2, p0, Leb/h;->e:I

    iput-object p1, p0, Leb/h;->h:Leb/o0;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Boolean;
    .locals 1

    iget v0, p0, Leb/h;->e:I

    iget-object p0, p0, Leb/h;->h:Leb/o0;

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    .line 22
    :pswitch_0
    invoke-virtual {p0}, Leb/o0;->q()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    move-result-object v0

    .line 23
    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->v:Ljava/util/LinkedHashMap;

    .line 24
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lhb/j0;

    if-eqz p0, :cond_0

    iget-boolean p0, p0, Lhb/j0;->d:Z

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 25
    :goto_1
    invoke-virtual {p0}, Leb/o0;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 26
    invoke-static {p0}, Leb/o0;->t(Landroid/content/Context;)Z

    move-result p0

    .line 27
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x5
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()Ljava/lang/Object;
    .locals 2

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Leb/h;->e:I

    packed-switch v1, :pswitch_data_0

    goto :goto_2

    .line 28
    :pswitch_0
    invoke-virtual {p0}, Leb/h;->invoke()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 29
    :pswitch_1
    invoke-virtual {p0}, Leb/h;->invoke()V

    return-object v0

    .line 30
    :pswitch_2
    iget-object p0, p0, Leb/h;->h:Leb/o0;

    iget-object p0, p0, Leb/o0;->n:Lbb/g;

    if-eqz p0, :cond_0

    .line 31
    iget-object p0, p0, Lbb/g;->h:Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz p0, :cond_0

    .line 32
    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getColor()Landroidx/lifecycle/MutableLiveData;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-nez p0, :cond_1

    const/4 p0, -0x1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    :goto_1
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 33
    :pswitch_3
    invoke-virtual {p0}, Leb/h;->invoke()V

    return-object v0

    .line 34
    :pswitch_4
    invoke-virtual {p0}, Leb/h;->invoke()V

    return-object v0

    .line 35
    :pswitch_5
    invoke-virtual {p0}, Leb/h;->invoke()V

    return-object v0

    .line 36
    :goto_2
    invoke-virtual {p0}, Leb/h;->invoke()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()V
    .locals 6

    const/4 v0, 0x0

    iget v1, p0, Leb/h;->e:I

    iget-object p0, p0, Leb/h;->h:Leb/o0;

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_1

    .line 1
    :pswitch_0
    iget-object v1, p0, Leb/o0;->n:Lbb/g;

    if-eqz v1, :cond_4

    .line 2
    iget-object v1, v1, Lbb/g;->h:Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-nez v1, :cond_0

    goto :goto_0

    .line 3
    :cond_0
    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getColor()Landroidx/lifecycle/MutableLiveData;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    .line 4
    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v4

    .line 5
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 6
    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getUseCustomColor()Z

    move-result v1

    .line 7
    invoke-virtual {p0}, Leb/o0;->u()Z

    move-result v5

    .line 8
    invoke-virtual {v4, v2, v1, v3, v5}, Lhb/i0;->s1(IZZZ)Z

    .line 9
    :cond_1
    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object v1

    invoke-virtual {v1}, Leb/w2;->i()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 10
    iget-object v1, p0, Leb/o0;->n:Lbb/g;

    if-eqz v1, :cond_4

    .line 11
    invoke-virtual {p0, v1}, Leb/o0;->o(Lbb/g;)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v1

    .line 12
    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v2

    .line 13
    iget-object v2, v2, Lhb/i0;->I:Lcom/honeyspace/sdk/source/entity/IconStyle;

    if-eqz v2, :cond_2

    .line 14
    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getTextColor()I

    move-result v4

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getTextColor()I

    move-result v2

    if-ne v4, v2, :cond_2

    move v0, v3

    :cond_2
    xor-int/2addr v0, v3

    if-eqz v0, :cond_3

    .line 15
    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v2

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getTextColor()I

    move-result v1

    invoke-virtual {v2, v1}, Lhb/i0;->b1(I)V

    .line 16
    :cond_3
    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object p0

    .line 17
    iget-object p0, p0, Leb/w2;->h:Leb/u1;

    if-eqz p0, :cond_4

    .line 18
    invoke-interface {p0, v0}, Leb/s1;->d(Z)V

    :cond_4
    :goto_0
    return-void

    .line 19
    :pswitch_1
    invoke-virtual {p0}, Leb/o0;->s()V

    return-void

    :pswitch_2
    const/4 v1, 0x0

    const/16 v2, 0xf

    .line 20
    invoke-static {p0, v0, v1, v0, v2}, Leb/o0;->x(Leb/o0;ILcom/honeyspace/sdk/HoneyState;ZI)V

    return-void

    .line 21
    :goto_1
    invoke-virtual {p0}, Leb/o0;->q()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->g(I)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
