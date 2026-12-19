.class public final synthetic Lcom/honeyspace/ui/common/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/honeyspace/ui/common/MultiSelectPanel;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/ui/common/MultiSelectPanel;I)V
    .locals 0

    iput p2, p0, Lcom/honeyspace/ui/common/g;->e:I

    iput-object p1, p0, Lcom/honeyspace/ui/common/g;->h:Lcom/honeyspace/ui/common/MultiSelectPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget v0, p0, Lcom/honeyspace/ui/common/g;->e:I

    iget-object p0, p0, Lcom/honeyspace/ui/common/g;->h:Lcom/honeyspace/ui/common/MultiSelectPanel;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->b(Lcom/honeyspace/ui/common/MultiSelectPanel;)V

    return-void

    :goto_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->runPendingUninstall()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
