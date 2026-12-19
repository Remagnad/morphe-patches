.class public final synthetic Ltk/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/stub/SamsungAccountManager$SamsungAccountListener;
.implements Lcom/honeyspace/common/stub/ExtukManager$ExtukListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ltk/h;

.field public final synthetic c:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Ltk/h;Landroid/content/Context;I)V
    .locals 0

    iput p3, p0, Ltk/e;->a:I

    iput-object p1, p0, Ltk/e;->b:Ltk/h;

    iput-object p2, p0, Ltk/e;->c:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onResult()V
    .locals 2

    iget v0, p0, Ltk/e;->a:I

    iget-object v1, p0, Ltk/e;->c:Landroid/content/Context;

    iget-object p0, p0, Ltk/e;->b:Ltk/h;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object p0, p0, Ltk/h;->c:Lcom/honeyspace/common/stub/SamsungAccountManager;

    invoke-virtual {p0, v1}, Lcom/honeyspace/common/stub/SamsungAccountManager;->unbindService(Landroid/content/Context;)V

    return-void

    :goto_0
    iget-object p0, p0, Ltk/h;->d:Lcom/honeyspace/common/stub/ExtukManager;

    invoke-virtual {p0, v1}, Lcom/honeyspace/common/stub/ExtukManager;->unbindService(Landroid/content/Context;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
