.class public final synthetic Lcom/honeyspace/transition/utils/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/os/Handler$Callback;


# instance fields
.field public final synthetic e:Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/utils/c;->e:Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/utils/c;->e:Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;

    invoke-static {p0, p1}, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;->b(Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;Landroid/os/Message;)Z

    move-result p0

    return p0
.end method
