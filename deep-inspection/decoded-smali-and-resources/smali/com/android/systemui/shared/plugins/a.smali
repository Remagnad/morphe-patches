.class public final synthetic Lcom/android/systemui/shared/plugins/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/android/systemui/shared/plugins/PluginActionManager;

.field public final synthetic i:Lcom/android/systemui/shared/plugins/PluginInstance;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/shared/plugins/PluginActionManager;Lcom/android/systemui/shared/plugins/PluginInstance;I)V
    .locals 0

    iput p3, p0, Lcom/android/systemui/shared/plugins/a;->e:I

    iput-object p1, p0, Lcom/android/systemui/shared/plugins/a;->h:Lcom/android/systemui/shared/plugins/PluginActionManager;

    iput-object p2, p0, Lcom/android/systemui/shared/plugins/a;->i:Lcom/android/systemui/shared/plugins/PluginInstance;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget v0, p0, Lcom/android/systemui/shared/plugins/a;->e:I

    iget-object v1, p0, Lcom/android/systemui/shared/plugins/a;->i:Lcom/android/systemui/shared/plugins/PluginInstance;

    iget-object p0, p0, Lcom/android/systemui/shared/plugins/a;->h:Lcom/android/systemui/shared/plugins/PluginActionManager;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0, v1}, Lcom/android/systemui/shared/plugins/PluginActionManager;->g(Lcom/android/systemui/shared/plugins/PluginActionManager;Lcom/android/systemui/shared/plugins/PluginInstance;)V

    return-void

    :pswitch_1
    invoke-static {p0, v1}, Lcom/android/systemui/shared/plugins/PluginActionManager;->a(Lcom/android/systemui/shared/plugins/PluginActionManager;Lcom/android/systemui/shared/plugins/PluginInstance;)V

    return-void

    :pswitch_2
    invoke-static {p0, v1}, Lcom/android/systemui/shared/plugins/PluginActionManager;->c(Lcom/android/systemui/shared/plugins/PluginActionManager;Lcom/android/systemui/shared/plugins/PluginInstance;)V

    return-void

    :goto_0
    invoke-static {p0, v1}, Lcom/android/systemui/shared/plugins/PluginActionManager;->d(Lcom/android/systemui/shared/plugins/PluginActionManager;Lcom/android/systemui/shared/plugins/PluginInstance;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
