.class public final Ljf/k;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljf/q;

.field public final synthetic i:Lcom/honeyspace/sdk/database/entity/ItemData;


# direct methods
.method public synthetic constructor <init>(Ljf/q;Lcom/honeyspace/sdk/database/entity/ItemData;I)V
    .locals 0

    iput p3, p0, Ljf/k;->e:I

    iput-object p1, p0, Ljf/k;->h:Ljf/q;

    iput-object p2, p0, Ljf/k;->i:Lcom/honeyspace/sdk/database/entity/ItemData;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Ljf/k;->e:I

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 15
    :pswitch_0
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljf/k;->invoke(Ljava/lang/String;)V

    return-object v0

    .line 16
    :pswitch_1
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljf/k;->invoke(Ljava/lang/String;)V

    return-object v0

    .line 17
    :pswitch_2
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljf/k;->invoke(Ljava/lang/String;)V

    return-object v0

    .line 18
    :goto_0
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljf/k;->invoke(Ljava/lang/String;)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Ljava/lang/String;)V
    .locals 3

    iget v0, p0, Ljf/k;->e:I

    iget-object v1, p0, Ljf/k;->i:Lcom/honeyspace/sdk/database/entity/ItemData;

    iget-object p0, p0, Ljf/k;->h:Ljf/q;

    const-string v2, "it"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    iget-object p0, p0, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    const-string p1, "invalid pair apps in workspace"

    .line 3
    invoke-interface {p0, v1, p1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    return-void

    .line 4
    :pswitch_1
    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5
    iget-object p0, p0, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    const-string v0, "data"

    .line 6
    invoke-static {v1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "invalid shortcut intent - "

    .line 7
    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 8
    invoke-interface {p0, v1, p1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    return-void

    .line 9
    :pswitch_2
    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 10
    iget-object p0, p0, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    .line 11
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "invalid shortcut in workspace("

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v1, p1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    return-void

    .line 12
    :goto_0
    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 13
    iget-object p0, p0, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    const-string p1, "invalid shortcut in workspace"

    .line 14
    invoke-interface {p0, v1, p1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
