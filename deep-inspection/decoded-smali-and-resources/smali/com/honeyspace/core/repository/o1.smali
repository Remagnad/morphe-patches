.class public final Lcom/honeyspace/core/repository/o1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Landroid/os/UserHandle;


# direct methods
.method public synthetic constructor <init>(Landroid/os/UserHandle;I)V
    .locals 0

    iput p2, p0, Lcom/honeyspace/core/repository/o1;->e:I

    iput-object p1, p0, Lcom/honeyspace/core/repository/o1;->h:Landroid/os/UserHandle;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Ljava/lang/Boolean;
    .locals 1

    iget v0, p0, Lcom/honeyspace/core/repository/o1;->e:I

    iget-object p0, p0, Lcom/honeyspace/core/repository/o1;->h:Landroid/os/UserHandle;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const-string v0, "it"

    .line 1
    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object p1

    invoke-static {p1, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :goto_0
    const-string v0, "key"

    .line 3
    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object p1

    invoke-static {p1, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lcom/honeyspace/core/repository/o1;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 5
    :pswitch_0
    check-cast p1, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {p0, p1}, Lcom/honeyspace/core/repository/o1;->invoke(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 6
    :goto_0
    check-cast p1, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {p0, p1}, Lcom/honeyspace/core/repository/o1;->invoke(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
