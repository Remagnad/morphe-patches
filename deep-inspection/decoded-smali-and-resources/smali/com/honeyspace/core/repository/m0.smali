.class public final Lcom/honeyspace/core/repository/m0;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/honeyspace/core/repository/r0;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/core/repository/r0;I)V
    .locals 0

    iput p2, p0, Lcom/honeyspace/core/repository/m0;->e:I

    iput-object p1, p0, Lcom/honeyspace/core/repository/m0;->h:Lcom/honeyspace/core/repository/r0;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Ljava/lang/Boolean;
    .locals 2

    iget v0, p0, Lcom/honeyspace/core/repository/m0;->e:I

    iget-object p0, p0, Lcom/honeyspace/core/repository/m0;->h:Lcom/honeyspace/core/repository/r0;

    const-string v1, "it"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    iget-object p0, p0, Lcom/honeyspace/core/repository/r0;->p:Ljava/util/ArrayList;

    .line 3
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 4
    :goto_0
    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5
    iget-object p0, p0, Lcom/honeyspace/core/repository/r0;->p:Ljava/util/ArrayList;

    .line 6
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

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

    iget v0, p0, Lcom/honeyspace/core/repository/m0;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 7
    :pswitch_0
    check-cast p1, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {p0, p1}, Lcom/honeyspace/core/repository/m0;->invoke(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 8
    :goto_0
    check-cast p1, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {p0, p1}, Lcom/honeyspace/core/repository/m0;->invoke(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
