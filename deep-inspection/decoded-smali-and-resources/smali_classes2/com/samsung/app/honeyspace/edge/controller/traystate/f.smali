.class public final synthetic Lcom/samsung/app/honeyspace/edge/controller/traystate/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;


# direct methods
.method public synthetic constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;I)V
    .locals 0

    iput p2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/f;->e:I

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/f;->h:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/f;->e:I

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/f;->h:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->l(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;)V

    return-void

    :pswitch_1
    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->j(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;)V

    return-void

    :goto_0
    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->k(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
