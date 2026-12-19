.class public final synthetic Lq4/d1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/stub/SamsungAccountManager$SamsungAccountListener;
.implements Lcom/honeyspace/common/stub/ExtukManager$ExtukListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lq4/e1;


# direct methods
.method public synthetic constructor <init>(Lq4/e1;I)V
    .locals 0

    iput p2, p0, Lq4/d1;->a:I

    iput-object p1, p0, Lq4/d1;->b:Lq4/e1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onResult()V
    .locals 3

    iget v0, p0, Lq4/d1;->a:I

    iget-object p0, p0, Lq4/d1;->b:Lq4/e1;

    const-string v1, "this$0"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lq4/e1;->b:Ljava/lang/String;

    const-string v1, "onResult"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lq4/e1;->c:Lcom/honeyspace/common/stub/SamsungAccountManager;

    iget-object v1, p0, Lq4/e1;->a:Landroid/content/Context;

    if-eqz v0, :cond_0

    invoke-virtual {v0, v1}, Lcom/honeyspace/common/stub/SamsungAccountManager;->unbindService(Landroid/content/Context;)V

    :cond_0
    iget-object v0, p0, Lq4/e1;->e:Lq4/d1;

    if-nez v0, :cond_1

    new-instance v0, Lq4/d1;

    const/4 v2, 0x1

    invoke-direct {v0, p0, v2}, Lq4/d1;-><init>(Lq4/e1;I)V

    iput-object v0, p0, Lq4/e1;->e:Lq4/d1;

    :cond_1
    iget-object v0, p0, Lq4/e1;->d:Lcom/honeyspace/common/stub/ExtukManager;

    if-eqz v0, :cond_2

    iget-object p0, p0, Lq4/e1;->e:Lq4/d1;

    invoke-virtual {v0, p0}, Lcom/honeyspace/common/stub/ExtukManager;->setListener(Lcom/honeyspace/common/stub/ExtukManager$ExtukListener;)V

    invoke-virtual {v0, v1}, Lcom/honeyspace/common/stub/ExtukManager;->bindService(Landroid/content/Context;)V

    :cond_2
    return-void

    :goto_0
    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lq4/e1;->d:Lcom/honeyspace/common/stub/ExtukManager;

    if-eqz v0, :cond_3

    iget-object v1, p0, Lq4/e1;->a:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/honeyspace/common/stub/ExtukManager;->unbindService(Landroid/content/Context;)V

    :cond_3
    iget-object p0, p0, Lq4/e1;->g:Lum/a;

    if-eqz p0, :cond_4

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_4
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
