.class public final Lcom/honeyspace/common/utils/UserUnlockSource$broadcastReceiver$1;
.super Landroid/content/BroadcastReceiver;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/common/utils/UserUnlockSource;->broadcastReceiver(Lum/f;)Landroid/content/BroadcastReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $f:Lum/f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/f;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lum/f;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/f;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/common/utils/UserUnlockSource$broadcastReceiver$1;->$f:Lum/f;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "intent"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/common/utils/UserUnlockSource$broadcastReceiver$1;->$f:Lum/f;

    invoke-interface {v0, p1, p2, p0}, Lum/f;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
