.class public final synthetic Ll8/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/activity/result/b;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ll8/g;


# direct methods
.method public synthetic constructor <init>(Ll8/g;I)V
    .locals 0

    iput p2, p0, Ll8/b;->e:I

    iput-object p1, p0, Ll8/b;->h:Ll8/g;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;)V
    .locals 5

    const/4 v0, 0x0

    const-string v1, "honeySpaceManagerContainer"

    iget v2, p0, Ll8/b;->e:I

    iget-object p0, p0, Ll8/b;->h:Ll8/g;

    const-string v3, "this$0"

    packed-switch v2, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p1, Landroidx/activity/result/a;

    invoke-static {p0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget v2, p1, Landroidx/activity/result/a;->e:I

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Activity Result: code = "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v2, p0, Ll8/g;->honeySpaceManagerContainer:Lh8/y2;

    if-eqz v2, :cond_0

    iget p0, p0, Ll8/g;->h:I

    invoke-virtual {v2, p0}, Lh8/y2;->getHoneySystemController(I)Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/honeyspace/sdk/HoneySystemController;->onActivityResult(Landroidx/activity/result/a;)V

    return-void

    :cond_0
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :goto_0
    check-cast p1, Ljava/util/Map;

    invoke-static {p0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "Permission Result"

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v2, p0, Ll8/g;->honeySpaceManagerContainer:Lh8/y2;

    if-eqz v2, :cond_1

    iget p0, p0, Ll8/g;->h:I

    invoke-virtual {v2, p0}, Lh8/y2;->getHoneySystemController(I)Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object p0

    const-string v0, "it"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0, p1}, Lcom/honeyspace/sdk/HoneySystemController;->onPermissionResult(Ljava/util/Map;)V

    return-void

    :cond_1
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
