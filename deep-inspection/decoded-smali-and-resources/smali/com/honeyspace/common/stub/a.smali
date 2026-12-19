.class public final synthetic Lcom/honeyspace/common/stub/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/common/stub/a;->e:I

    iput-object p2, p0, Lcom/honeyspace/common/stub/a;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget v0, p0, Lcom/honeyspace/common/stub/a;->e:I

    iget-object p0, p0, Lcom/honeyspace/common/stub/a;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Lcom/honeyspace/common/stub/ExtukManager$1;

    invoke-static {p0}, Lcom/honeyspace/common/stub/ExtukManager$1;->a(Lcom/honeyspace/common/stub/ExtukManager$1;)V

    return-void

    :goto_0
    check-cast p0, Lcom/honeyspace/common/stub/SamsungAccountManager;

    invoke-static {p0}, Lcom/honeyspace/common/stub/SamsungAccountManager;->b(Lcom/honeyspace/common/stub/SamsungAccountManager;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
