.class public final Lhj/d;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lhj/z;


# direct methods
.method public synthetic constructor <init>(Lhj/z;I)V
    .locals 0

    iput p2, p0, Lhj/d;->e:I

    iput-object p1, p0, Lhj/d;->h:Lhj/z;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 4

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lhj/d;->e:I

    const-class v2, Lcom/honeyspace/common/di/SingletonEntryPoint;

    iget-object v3, p0, Lhj/d;->h:Lhj/z;

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 10
    :pswitch_0
    invoke-virtual {p0}, Lhj/d;->invoke()V

    return-object v0

    .line 11
    :pswitch_1
    iget-object p0, v3, Lhj/z;->e:Landroid/content/Context;

    .line 12
    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v2}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 13
    invoke-interface {p0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getGlobalSettingsDataSource()Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    move-result-object p0

    return-object p0

    .line 14
    :pswitch_2
    invoke-virtual {p0}, Lhj/d;->invoke()V

    return-object v0

    .line 15
    :pswitch_3
    iget-object p0, v3, Lhj/z;->e:Landroid/content/Context;

    .line 16
    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v2}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 17
    invoke-interface {p0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object p0

    return-object p0

    .line 18
    :goto_0
    invoke-virtual {p0}, Lhj/d;->invoke()V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()V
    .locals 1

    iget v0, p0, Lhj/d;->e:I

    iget-object p0, p0, Lhj/d;->h:Lhj/z;

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    .line 1
    :pswitch_1
    iget-object p0, p0, Lhj/z;->F:Lhj/h;

    .line 2
    iget-object p0, p0, Lhj/h;->b:Lkotlin/jvm/internal/k;

    .line 3
    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    return-void

    .line 4
    :pswitch_2
    iget-boolean v0, p0, Lhj/z;->j:Z

    if-eqz v0, :cond_0

    .line 5
    iget-object p0, p0, Lhj/z;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    .line 6
    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->v()V

    :cond_0
    return-void

    .line 7
    :goto_0
    iget-object p0, p0, Lhj/z;->F:Lhj/h;

    .line 8
    iget-object p0, p0, Lhj/h;->b:Lkotlin/jvm/internal/k;

    .line 9
    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
