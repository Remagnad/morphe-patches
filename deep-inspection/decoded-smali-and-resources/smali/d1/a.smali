.class public final Ld1/a;
.super Landroid/database/ContentObserver;
.source "SourceFile"


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/common/log/LogTag;I)V
    .locals 0

    .line 1
    iput p2, p0, Ld1/a;->a:I

    iput-object p1, p0, Ld1/a;->b:Ljava/lang/Object;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method

.method public constructor <init>(Ld1/b;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Ld1/a;->a:I

    .line 3
    iput-object p1, p0, Ld1/a;->b:Ljava/lang/Object;

    .line 4
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    invoke-direct {p0, p1}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Landroid/os/Handler;I)V
    .locals 0

    .line 2
    iput p3, p0, Ld1/a;->a:I

    iput-object p1, p0, Ld1/a;->b:Ljava/lang/Object;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public final deliverSelfNotifications()Z
    .locals 1

    iget v0, p0, Ld1/a;->a:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0}, Landroid/database/ContentObserver;->deliverSelfNotifications()Z

    move-result p0

    return p0

    :pswitch_0
    const/4 p0, 0x1

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final onChange(Z)V
    .locals 9

    const/4 v0, 0x0

    iget v1, p0, Ld1/a;->a:I

    iget-object v2, p0, Ld1/a;->b:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    :pswitch_0
    invoke-super {p0, p1}, Landroid/database/ContentObserver;->onChange(Z)V

    return-void

    .line 1
    :pswitch_1
    invoke-super {p0, p1}, Landroid/database/ContentObserver;->onChange(Z)V

    .line 2
    check-cast v2, Lwk/e;

    iget-object p0, v2, Lwk/e;->a:Landroid/content/Context;

    .line 3
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string p1, "user_setup_complete"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    const/4 p1, 0x1

    if-eqz p0, :cond_0

    move v0, p1

    :cond_0
    if-eqz v0, :cond_1

    .line 4
    iget-object p0, v2, Lwk/e;->g:Lwk/d;

    if-eqz p0, :cond_1

    .line 5
    invoke-interface {p0, p1}, Lwk/d;->onUserSetupChanged(Z)V

    :cond_1
    return-void

    .line 6
    :pswitch_2
    invoke-super {p0, p1}, Landroid/database/ContentObserver;->onChange(Z)V

    .line 7
    check-cast v2, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgeScreenSettingsMain;

    invoke-virtual {v2}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lzn/a;->I(Landroid/content/Context;)Z

    move-result p0

    .line 8
    iget-object p1, v2, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgeScreenSettingsMain;->j:Landroidx/appcompat/widget/SeslSwitchBar;

    .line 9
    iget-object p1, p1, Landroidx/appcompat/widget/SeslSwitchBar;->h:Landroidx/appcompat/widget/SeslToggleSwitch;

    .line 10
    invoke-virtual {p1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result p1

    if-eq p1, p0, :cond_2

    .line 11
    iget-object p1, v2, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgeScreenSettingsMain;->j:Landroidx/appcompat/widget/SeslSwitchBar;

    invoke-virtual {p1, p0}, Landroidx/appcompat/widget/SeslSwitchBar;->setChecked(Z)V

    :cond_2
    return-void

    .line 12
    :pswitch_3
    check-cast v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "Discover Value is Change "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 13
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    invoke-static {v2}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    new-instance v6, Lma/g1;

    invoke-direct {v6, v2, v0}, Lma/g1;-><init>(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    .line 15
    :pswitch_4
    check-cast v2, Lcom/honeyspace/core/repository/y;

    const-string p0, "game app hidden setting provider changed "

    invoke-static {v2, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 16
    invoke-static {v2}, Lcom/honeyspace/core/repository/y;->a(Lcom/honeyspace/core/repository/y;)V

    .line 17
    iget-object v3, v2, Lcom/honeyspace/core/repository/y;->h:Lkotlinx/coroutines/CoroutineScope;

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 18
    new-instance v6, Lcom/honeyspace/core/repository/w;

    invoke-direct {v6, v2, v0}, Lcom/honeyspace/core/repository/w;-><init>(Lcom/honeyspace/core/repository/y;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    .line 19
    :pswitch_5
    invoke-super {p0, p1}, Landroid/database/ContentObserver;->onChange(Z)V

    .line 20
    check-cast v2, Lcom/honeyspace/core/repository/e;

    invoke-static {v2}, Lcom/honeyspace/core/repository/e;->a(Lcom/honeyspace/core/repository/e;)V

    return-void

    .line 21
    :pswitch_6
    check-cast v2, Ld1/b;

    .line 22
    iget-boolean p0, v2, Ld1/b;->h:Z

    if-eqz p0, :cond_3

    .line 23
    iget-object p0, v2, Ld1/b;->i:Landroid/database/Cursor;

    if-eqz p0, :cond_3

    invoke-interface {p0}, Landroid/database/Cursor;->isClosed()Z

    move-result p0

    if-nez p0, :cond_3

    .line 24
    iget-object p0, v2, Ld1/b;->i:Landroid/database/Cursor;

    invoke-interface {p0}, Landroid/database/Cursor;->requery()Z

    move-result p0

    iput-boolean p0, v2, Ld1/b;->e:Z

    :cond_3
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public final onChange(ZLandroid/net/Uri;)V
    .locals 1

    iget v0, p0, Ld1/a;->a:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1, p2}, Landroid/database/ContentObserver;->onChange(ZLandroid/net/Uri;)V

    return-void

    .line 25
    :pswitch_0
    iget-object p0, p0, Ld1/a;->b:Ljava/lang/Object;

    check-cast p0, Landroidx/emoji2/text/s;

    invoke-virtual {p0}, Landroidx/emoji2/text/s;->c()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method
