.class public final Ldc/j;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ldc/m;

.field public final synthetic i:Lcom/honeyspace/sdk/database/entity/ItemData;


# direct methods
.method public synthetic constructor <init>(Ldc/m;Lcom/honeyspace/sdk/database/entity/ItemData;I)V
    .locals 0

    iput p3, p0, Ldc/j;->e:I

    iput-object p1, p0, Ldc/j;->h:Ldc/m;

    iput-object p2, p0, Ldc/j;->i:Lcom/honeyspace/sdk/database/entity/ItemData;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Ldc/j;->e:I

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 16
    :pswitch_0
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Ldc/j;->invoke(Ljava/lang/String;)V

    return-object v0

    .line 17
    :pswitch_1
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Ldc/j;->invoke(Ljava/lang/String;)V

    return-object v0

    .line 18
    :pswitch_2
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Ldc/j;->invoke(Ljava/lang/String;)V

    return-object v0

    .line 19
    :pswitch_3
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Ldc/j;->invoke(Ljava/lang/String;)V

    return-object v0

    .line 20
    :goto_0
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Ldc/j;->invoke(Ljava/lang/String;)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Ljava/lang/String;)V
    .locals 4

    iget v0, p0, Ldc/j;->e:I

    const-string v1, "invalid pair apps item"

    iget-object v2, p0, Ldc/j;->i:Lcom/honeyspace/sdk/database/entity/ItemData;

    iget-object p0, p0, Ldc/j;->h:Ldc/m;

    const-string v3, "it"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    iget-object p0, p0, Ldc/m;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    .line 3
    invoke-interface {p0, v2, v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    return-void

    .line 4
    :pswitch_1
    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5
    iget-object p0, p0, Ldc/m;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    const-string p1, "child"

    .line 6
    invoke-static {v2, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0, v2, v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    return-void

    .line 7
    :pswitch_2
    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 8
    iget-object p0, p0, Ldc/m;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    const-string p1, "data"

    .line 9
    invoke-static {v2, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "invalid shortcut intent"

    invoke-interface {p0, v2, p1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    return-void

    .line 10
    :pswitch_3
    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 11
    iget-object p0, p0, Ldc/m;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    const-string v0, "invalid shortcut intent - "

    .line 12
    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v2, p1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    return-void

    .line 13
    :goto_0
    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 14
    iget-object p0, p0, Ldc/m;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    const-string p1, "invalid shortcut in hotseat"

    .line 15
    invoke-interface {p0, v2, p1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
