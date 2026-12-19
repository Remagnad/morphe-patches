.class public final Lba/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lba/f;->e:I

    iput-object p2, p0, Lba/f;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Integer;)Ljava/lang/Object;
    .locals 5

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lba/f;->e:I

    const/4 v2, 0x5

    const/4 v3, -0x1

    const/4 v4, 0x1

    iget-object p0, p0, Lba/f;->h:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    goto :goto_4

    :pswitch_0
    check-cast p0, Lcom/honeyspace/search/ui/setting/SearchLocationSettingActivity;

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p1, v4, :cond_1

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Configuration;->semIsPopOver()Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    :goto_0
    move v2, v3

    :goto_1
    invoke-virtual {p0, v2}, Landroid/app/Activity;->setRequestedOrientation(I)V

    return-object v0

    :pswitch_1
    check-cast p0, Lcom/honeyspace/search/ui/honeypot/presentation/privacy/SearchPrivacyPermissionActivity;

    if-nez p1, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p1, v4, :cond_3

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Configuration;->semIsPopOver()Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_3

    :cond_3
    :goto_2
    move v2, v3

    :goto_3
    invoke-virtual {p0, v2}, Landroid/app/Activity;->setRequestedOrientation(I)V

    return-object v0

    :goto_4
    check-cast p0, Lcom/honeyspace/search/ui/setting/SearchMainSettingActivity;

    if-nez p1, :cond_4

    goto :goto_5

    :cond_4
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p1, v4, :cond_5

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Configuration;->semIsPopOver()Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_6

    :cond_5
    :goto_5
    move v2, v3

    :goto_6
    invoke-virtual {p0, v2}, Landroid/app/Activity;->setRequestedOrientation(I)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4

    iget v0, p0, Lba/f;->e:I

    sget-object v1, Lmm/n;->a:Lmm/n;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lba/f;->a(Ljava/lang/Integer;)Ljava/lang/Object;

    return-object v1

    :pswitch_1
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lba/f;->a(Ljava/lang/Integer;)Ljava/lang/Object;

    return-object v1

    :pswitch_2
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lba/f;->a(Ljava/lang/Integer;)Ljava/lang/Object;

    return-object v1

    :goto_0
    check-cast p1, Lyc/f;

    instance-of v0, p1, Lyc/a;

    iget-object p0, p0, Lba/f;->h:Ljava/lang/Object;

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lyc/f;->a()Lyc/g;

    move-result-object v0

    invoke-virtual {v0}, Lyc/g;->c()I

    move-result v0

    check-cast p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-static {p0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->h(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;)Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->getPrimaryDisplayId()I

    move-result v2

    if-ne v0, v2, :cond_1

    invoke-virtual {p1}, Lyc/f;->a()Lyc/g;

    move-result-object v0

    invoke-virtual {v0}, Lyc/g;->e()I

    move-result v0

    invoke-virtual {p1}, Lyc/f;->a()Lyc/g;

    move-result-object v2

    invoke-virtual {v2}, Lyc/g;->a()Landroid/content/ComponentName;

    move-result-object v2

    invoke-virtual {p1}, Lyc/f;->a()Lyc/g;

    move-result-object p1

    invoke-virtual {p1}, Lyc/g;->f()I

    move-result p1

    invoke-static {p1}, Landroid/os/UserHandle;->semOf(I)Landroid/os/UserHandle;

    move-result-object p1

    const-string v3, "semOf(event.item.userId)"

    invoke-static {p1, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, v0, v2, p1, p2}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->b(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ILandroid/content/ComponentName;Landroid/os/UserHandle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_1

    move-object v1, p0

    goto :goto_2

    :cond_0
    instance-of p2, p1, Lyc/e;

    if-eqz p2, :cond_1

    check-cast p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-virtual {p1}, Lyc/f;->a()Lyc/g;

    move-result-object p2

    invoke-virtual {p2}, Lyc/g;->e()I

    move-result p2

    invoke-static {p0, p2}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->f(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;I)Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfc/i;

    invoke-virtual {p1}, Lyc/f;->a()Lyc/g;

    move-result-object v2

    invoke-virtual {v2}, Lyc/g;->e()I

    move-result v2

    invoke-static {v2, v0, p0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->o(ILfc/i;Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;)V

    goto :goto_1

    :cond_1
    :goto_2
    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
