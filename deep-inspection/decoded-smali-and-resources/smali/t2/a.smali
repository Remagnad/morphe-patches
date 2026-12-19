.class public final synthetic Lt2/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:I

.field public final synthetic i:Ljava/lang/Object;

.field public final synthetic j:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroidx/preference/PreferenceFragmentCompat;Ljava/lang/String;II)V
    .locals 0

    .line 1
    iput p4, p0, Lt2/a;->e:I

    iput-object p1, p0, Lt2/a;->i:Ljava/lang/Object;

    iput-object p2, p0, Lt2/a;->j:Ljava/lang/Object;

    iput p3, p0, Lt2/a;->h:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;I)V
    .locals 0

    .line 2
    iput p4, p0, Lt2/a;->e:I

    iput-object p1, p0, Lt2/a;->i:Ljava/lang/Object;

    iput p2, p0, Lt2/a;->h:I

    iput-object p3, p0, Lt2/a;->j:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 10

    const/4 v0, 0x0

    const/4 v1, 0x2

    iget v2, p0, Lt2/a;->e:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    iget-object v5, p0, Lt2/a;->j:Ljava/lang/Object;

    iget v6, p0, Lt2/a;->h:I

    iget-object p0, p0, Lt2/a;->i:Ljava/lang/Object;

    packed-switch v2, :pswitch_data_0

    goto/16 :goto_4

    :pswitch_0
    check-cast p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/EdgeScreenSettingsMainFragment;

    check-cast v5, Ljava/lang/String;

    sget v1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/EdgeScreenSettingsMainFragment;->S:I

    invoke-virtual {p0, v5}, Landroidx/preference/PreferenceFragmentCompat;->b(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Landroidx/preference/PreferenceFragmentCompat;->i:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0, v6}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/t2;

    move-result-object p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    iget-object p0, p0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    const/16 v1, 0x40

    invoke-virtual {p0, v1, v0}, Landroid/view/View;->performAccessibilityAction(ILandroid/os/Bundle;)Z

    :goto_0
    return-void

    :pswitch_1
    check-cast p0, Lcg/b;

    check-cast v5, Landroid/content/ComponentName;

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$widgetComponentName"

    invoke-static {v5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "smart_widget_id"

    invoke-virtual {v0, v1, v6}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    const-string v1, "widget_component_name"

    invoke-virtual {v0, v1, v5}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    iget-object p0, p0, Lcg/b;->a:Lzf/a;

    check-cast p0, Lzf/b;

    const-string v1, "submit_raw_feedback_widget"

    invoke-virtual {p0, v0, v1}, Lzf/b;->b(Landroid/os/Bundle;Ljava/lang/String;)Landroid/os/Bundle;

    return-void

    :pswitch_2
    check-cast p0, Lf7/f;

    check-cast v5, Landroid/os/Bundle;

    sget-object v2, Lf7/f;->d:Lj7/a;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lf7/f;->d:Lj7/a;

    :try_start_0
    iget-object v7, p0, Lf7/f;->a:Landroid/content/Context;

    iget-wide v8, p0, Lf7/f;->c:J

    sget-object p0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-static {v7, v8, v9, p0}, Lf7/i;->a(Landroid/content/Context;JLjava/util/concurrent/TimeUnit;)Le7/c;

    move-result-object p0

    if-eqz p0, :cond_5

    sget-object v7, Landroid/os/Bundle;->EMPTY:Landroid/os/Bundle;

    check-cast p0, Le7/a;

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v8
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    const-string v9, "com.google.android.setupcompat.ISetupCompatService"

    invoke-virtual {v8, v9}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Landroid/os/Parcel;->writeInt(I)V

    if-eqz v5, :cond_2

    invoke-virtual {v8, v4}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {v5, v8, v3}, Landroid/os/Bundle;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_1

    :cond_2
    invoke-virtual {v8, v3}, Landroid/os/Parcel;->writeInt(I)V

    :goto_1
    if-eqz v7, :cond_3

    invoke-virtual {v8, v4}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {v7, v8, v3}, Landroid/os/Bundle;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_2

    :cond_3
    invoke-virtual {v8, v3}, Landroid/os/Parcel;->writeInt(I)V

    :goto_2
    iget-object p0, p0, Le7/a;->e:Landroid/os/IBinder;

    invoke-interface {p0, v1, v8, v0, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-nez p0, :cond_4

    sget p0, Le7/b;->e:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_4
    :try_start_2
    invoke-virtual {v8}, Landroid/os/Parcel;->recycle()V

    goto :goto_3

    :catchall_0
    move-exception p0

    invoke-virtual {v8}, Landroid/os/Parcel;->recycle()V

    throw p0

    :cond_5
    const-string p0, "logMetric failed since service reference is null. Are the permissions valid?"

    invoke-virtual {v2, p0}, Lj7/a;->c(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_3

    :catch_0
    move-exception p0

    new-array v0, v4, [Ljava/lang/Object;

    aput-object v5, v0, v3

    const-string v1, "Exception occurred while trying to log metric = [%s]"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0, p0}, Lj7/a;->b(Ljava/lang/String;Ljava/lang/Exception;)V

    :goto_3
    return-void

    :pswitch_3
    check-cast p0, Lt2/b;

    iget-object p0, p0, Lt2/b;->a:Lt2/d;

    invoke-interface {p0, v6, v5}, Lt2/d;->b(ILjava/lang/Object;)V

    return-void

    :goto_4
    check-cast p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;

    check-cast v5, Ljava/lang/String;

    sget v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->P:I

    invoke-virtual {p0, v5}, Landroidx/preference/PreferenceFragmentCompat;->b(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object v0

    if-eqz v0, :cond_8

    iget-object p0, p0, Landroidx/preference/PreferenceFragmentCompat;->i:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0, v6}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/t2;

    move-result-object p0

    if-nez p0, :cond_6

    goto :goto_5

    :cond_6
    iget-object p0, p0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    div-int/2addr v0, v1

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v2

    div-int/2addr v2, v1

    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    int-to-float v0, v0

    int-to-float v2, v2

    invoke-virtual {v1, v0, v2}, Landroid/graphics/drawable/Drawable;->setHotspot(FF)V

    :cond_7
    invoke-virtual {p0, v4}, Landroid/view/View;->setPressed(Z)V

    invoke-virtual {p0, v3}, Landroid/view/View;->setPressed(Z)V

    :cond_8
    :goto_5
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
