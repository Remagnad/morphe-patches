.class public final Lgl/e;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/sec/android/app/launcher/AddItemActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/sec/android/app/launcher/AddItemActivity;I)V
    .locals 0

    iput p2, p0, Lgl/e;->e:I

    iput-object p1, p0, Lgl/e;->h:Lcom/sec/android/app/launcher/AddItemActivity;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lgl/e;->e:I

    iget-object p0, p0, Lgl/e;->h:Lcom/sec/android/app/launcher/AddItemActivity;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0}, Lcom/sec/android/app/launcher/AddItemActivity;->j(Lcom/sec/android/app/launcher/AddItemActivity;)Lgl/g;

    move-result-object p0

    check-cast p0, Lgl/q;

    iget-object p0, p0, Lgl/q;->d:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    return-object p0

    :pswitch_1
    invoke-static {p0}, Lcom/sec/android/app/launcher/AddItemActivity;->j(Lcom/sec/android/app/launcher/AddItemActivity;)Lgl/g;

    move-result-object p0

    check-cast p0, Lgl/q;

    iget-object p0, p0, Lgl/q;->f1:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/drag/PinItemRequestHolder;

    return-object p0

    :pswitch_2
    invoke-static {p0}, Lcom/sec/android/app/launcher/AddItemActivity;->j(Lcom/sec/android/app/launcher/AddItemActivity;)Lgl/g;

    move-result-object p0

    check-cast p0, Lgl/q;

    iget-object p0, p0, Lgl/q;->w1:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/HoneySpaceManager;

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneySpaceManager;->getHoneySharedData()Lcom/honeyspace/sdk/HoneySharedData;

    move-result-object p0

    return-object p0

    :pswitch_3
    invoke-static {p0}, Lcom/sec/android/app/launcher/AddItemActivity;->j(Lcom/sec/android/app/launcher/AddItemActivity;)Lgl/g;

    move-result-object p0

    check-cast p0, Lgl/q;

    invoke-virtual {p0}, Lgl/q;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object p0

    return-object p0

    :pswitch_4
    invoke-static {p0}, Lcom/sec/android/app/launcher/AddItemActivity;->j(Lcom/sec/android/app/launcher/AddItemActivity;)Lgl/g;

    move-result-object p0

    check-cast p0, Lgl/q;

    invoke-virtual {p0}, Lgl/q;->getHoneyDataSource()Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-result-object p0

    return-object p0

    :pswitch_5
    invoke-static {p0}, Lcom/sec/android/app/launcher/AddItemActivity;->j(Lcom/sec/android/app/launcher/AddItemActivity;)Lgl/g;

    move-result-object p0

    check-cast p0, Lgl/q;

    invoke-virtual {p0}, Lgl/q;->getHoneyAppWidgetHostHolder()Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->getCurrentHost()Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;

    move-result-object p0

    return-object p0

    :pswitch_6
    invoke-static {p0}, Lcom/sec/android/app/launcher/AddItemActivity;->j(Lcom/sec/android/app/launcher/AddItemActivity;)Lgl/g;

    move-result-object p0

    check-cast p0, Lgl/q;

    invoke-virtual {p0}, Lgl/q;->getCoverSyncHelper()Lcom/honeyspace/common/utils/CoverSyncHelper;

    move-result-object p0

    return-object p0

    :pswitch_7
    invoke-static {p0}, Lcom/sec/android/app/launcher/AddItemActivity;->j(Lcom/sec/android/app/launcher/AddItemActivity;)Lgl/g;

    move-result-object p0

    check-cast p0, Lgl/q;

    invoke-virtual {p0}, Lgl/q;->getCommonSettingsDataSource()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object p0

    return-object p0

    :pswitch_8
    invoke-static {p0}, Lcom/sec/android/app/launcher/AddItemActivity;->j(Lcom/sec/android/app/launcher/AddItemActivity;)Lgl/g;

    move-result-object p0

    check-cast p0, Lgl/q;

    iget-object p0, p0, Lgl/q;->g1:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    return-object p0

    :goto_0
    invoke-static {p0}, Lcom/sec/android/app/launcher/AddItemActivity;->j(Lcom/sec/android/app/launcher/AddItemActivity;)Lgl/g;

    move-result-object p0

    check-cast p0, Lgl/q;

    iget-object p0, p0, Lgl/q;->M1:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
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
