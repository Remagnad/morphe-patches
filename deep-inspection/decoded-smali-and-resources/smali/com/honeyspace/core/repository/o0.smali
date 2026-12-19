.class public final Lcom/honeyspace/core/repository/o0;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/String;

.field public final synthetic i:Landroid/os/UserHandle;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Landroid/os/UserHandle;I)V
    .locals 0

    iput p3, p0, Lcom/honeyspace/core/repository/o0;->e:I

    iput-object p1, p0, Lcom/honeyspace/core/repository/o0;->h:Ljava/lang/String;

    iput-object p2, p0, Lcom/honeyspace/core/repository/o0;->i:Landroid/os/UserHandle;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Ljava/lang/Boolean;
    .locals 3

    iget v0, p0, Lcom/honeyspace/core/repository/o0;->e:I

    iget-object v1, p0, Lcom/honeyspace/core/repository/o0;->i:Landroid/os/UserHandle;

    iget-object p0, p0, Lcom/honeyspace/core/repository/o0;->h:Ljava/lang/String;

    const-string v2, "it"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-virtual {p1, p0, v1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->equalsTo(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 3
    :pswitch_1
    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    invoke-virtual {p1, p0, v1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->equalsTo(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 5
    :goto_0
    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_1

    :cond_0
    const/4 p0, 0x0

    :goto_1
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    iget v0, p0, Lcom/honeyspace/core/repository/o0;->e:I

    const/4 v1, 0x1

    iget-object v2, p0, Lcom/honeyspace/core/repository/o0;->i:Landroid/os/UserHandle;

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/honeyspace/core/repository/o0;->h:Ljava/lang/String;

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    .line 7
    :pswitch_0
    check-cast p1, Landroid/content/pm/LauncherActivityInfo;

    const-string p0, "info"

    .line 8
    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 9
    invoke-virtual {p1}, Landroid/content/pm/LauncherActivityInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {p1}, Landroid/content/pm/LauncherActivityInfo;->getUser()Landroid/os/UserHandle;

    move-result-object p0

    invoke-static {p0, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 10
    :pswitch_1
    check-cast p1, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {p0, p1}, Lcom/honeyspace/core/repository/o0;->invoke(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 11
    :pswitch_2
    check-cast p1, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {p0, p1}, Lcom/honeyspace/core/repository/o0;->invoke(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 12
    :pswitch_3
    check-cast p1, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {p0, p1}, Lcom/honeyspace/core/repository/o0;->invoke(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 13
    :goto_1
    check-cast p1, Lod/a;

    const-string p0, "item"

    .line 14
    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 15
    iget-object p0, p1, Lod/a;->a:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 16
    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object p0

    invoke-static {p0, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_2

    :cond_1
    move v1, v3

    :goto_2
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
