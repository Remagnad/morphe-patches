.class public final Lzb/k;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lzb/l;


# direct methods
.method public synthetic constructor <init>(Lzb/l;I)V
    .locals 0

    iput p2, p0, Lzb/k;->e:I

    iput-object p1, p0, Lzb/k;->h:Lzb/l;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 2

    iget v0, p0, Lzb/k;->e:I

    const-class v1, Lcom/honeyspace/common/di/SingletonEntryPoint;

    iget-object p0, p0, Lzb/k;->h:Lzb/l;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object p0, p0, Lzb/l;->e:Landroid/content/Context;

    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-interface {p0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getCommonSettingsDataSource()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object p0

    return-object p0

    :pswitch_1
    iget-object p0, p0, Lzb/l;->e:Landroid/content/Context;

    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-interface {p0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getSALoggingHelper()Lcom/honeyspace/common/log/SALogging;

    move-result-object p0

    return-object p0

    :pswitch_2
    iget-object p0, p0, Lzb/l;->e:Landroid/content/Context;

    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-class v0, Lzb/m;

    invoke-static {p0, v0}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lzb/m;

    check-cast p0, Lgl/t;

    iget-object p0, p0, Lgl/t;->N0:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;

    return-object p0

    :goto_0
    iget-object v0, p0, Lzb/l;->e:Landroid/content/Context;

    invoke-static {v0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-interface {v0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getHoneySpaceUtility()Lcom/honeyspace/common/utils/HoneySpaceUtility;

    move-result-object v0

    iget-object p0, p0, Lzb/l;->e:Landroid/content/Context;

    invoke-interface {v0, p0}, Lcom/honeyspace/common/utils/HoneySpaceUtility;->getWindowBound(Landroid/content/Context;)Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
