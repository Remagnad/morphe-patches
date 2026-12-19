.class public final Lxa/i;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/honeyspace/ui/common/entity/HoneyPot;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/ui/common/entity/HoneyPot;I)V
    .locals 0

    iput p2, p0, Lxa/i;->e:I

    iput-object p1, p0, Lxa/i;->h:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lxa/i;->e:I

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 9
    :pswitch_0
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lxa/i;->invoke(Ljava/lang/String;)V

    return-object v0

    .line 10
    :pswitch_1
    check-cast p1, Ln2/d;

    const-string v0, "it"

    .line 11
    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 12
    iget-object p0, p0, Lxa/i;->h:Lcom/honeyspace/ui/common/entity/HoneyPot;

    check-cast p0, Lxa/l;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p0

    const-class v0, Landroid/os/UserManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/UserManager;

    .line 13
    invoke-interface {p1}, Ln2/b;->f()Ln2/c;

    move-result-object p1

    invoke-virtual {p1}, Ln2/c;->a()I

    move-result p1

    invoke-static {p1}, Landroid/os/UserHandle;->semOf(I)Landroid/os/UserHandle;

    move-result-object p1

    .line 14
    invoke-virtual {p0, p1}, Landroid/os/UserManager;->isQuietModeEnabled(Landroid/os/UserHandle;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 15
    :goto_0
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lxa/i;->invoke(Ljava/lang/String;)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Ljava/lang/String;)V
    .locals 2

    iget v0, p0, Lxa/i;->e:I

    iget-object p0, p0, Lxa/i;->h:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const-string v1, "it"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    check-cast p0, Lhc/q1;

    invoke-static {p0}, Lhc/q1;->f(Lhc/q1;)Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatSharedViewModel;

    move-result-object v0

    .line 3
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->semDisplayDeviceType:I

    .line 4
    invoke-virtual {v0, p0, p1}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatSharedViewModel;->c(ILjava/lang/String;)V

    return-void

    .line 5
    :goto_0
    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    check-cast p0, Lof/b5;

    invoke-static {p0}, Lof/b5;->a(Lof/b5;)Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceSharedViewModel;

    move-result-object v0

    .line 7
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->semDisplayDeviceType:I

    .line 8
    invoke-virtual {v0, p0, p1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceSharedViewModel;->b(ILjava/lang/String;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method
