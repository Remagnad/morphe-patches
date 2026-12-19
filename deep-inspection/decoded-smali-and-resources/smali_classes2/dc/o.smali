.class public final Ldc/o;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Ldc/o;->e:I

    iput-object p2, p0, Ldc/o;->h:Ljava/lang/Object;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final bridge synthetic invoke()Ljava/lang/Object;
    .locals 2

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Ldc/o;->e:I

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    invoke-virtual {p0}, Ldc/o;->invoke()V

    return-object v0

    .line 2
    :pswitch_1
    invoke-virtual {p0}, Ldc/o;->invoke()V

    return-object v0

    .line 3
    :pswitch_2
    invoke-virtual {p0}, Ldc/o;->invoke()V

    return-object v0

    .line 4
    :goto_0
    invoke-virtual {p0}, Ldc/o;->invoke()V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()V
    .locals 1

    iget v0, p0, Ldc/o;->e:I

    iget-object p0, p0, Ldc/o;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 5
    :pswitch_0
    invoke-static {}, Landroid/app/SemActivityTaskManager;->getInstance()Landroid/app/SemActivityTaskManager;

    move-result-object v0

    .line 6
    check-cast p0, Ldc/p;

    .line 7
    invoke-virtual {v0, p0}, Landroid/app/SemActivityTaskManager;->unregisterTaskChangeCallback(Landroid/app/SemTaskChangeCallback;)Z

    return-void

    .line 8
    :pswitch_1
    check-cast p0, Lhc/q1;

    invoke-static {p0}, Lhc/q1;->f(Lhc/q1;)Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatSharedViewModel;

    move-result-object v0

    .line 9
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->semDisplayDeviceType:I

    .line 10
    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatSharedViewModel;->a(I)V

    return-void

    .line 11
    :pswitch_2
    invoke-static {}, Landroid/app/SemActivityTaskManager;->getInstance()Landroid/app/SemActivityTaskManager;

    move-result-object v0

    .line 12
    check-cast p0, Ldc/p;

    .line 13
    invoke-virtual {v0, p0}, Landroid/app/SemActivityTaskManager;->unregisterTaskChangeCallback(Landroid/app/SemTaskChangeCallback;)Z

    return-void

    .line 14
    :goto_0
    check-cast p0, Lof/b5;

    invoke-static {p0}, Lof/b5;->a(Lof/b5;)Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceSharedViewModel;

    move-result-object v0

    .line 15
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->semDisplayDeviceType:I

    .line 16
    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceSharedViewModel;->a(I)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
