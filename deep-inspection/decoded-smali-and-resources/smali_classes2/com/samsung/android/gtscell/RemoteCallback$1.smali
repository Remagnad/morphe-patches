.class public final Lcom/samsung/android/gtscell/RemoteCallback$1;
.super Lcom/samsung/android/gtscell/IRemoteCallback$Stub;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/android/gtscell/RemoteCallback;-><init>(Lcom/samsung/android/gtscell/RemoteCallback$OnResultListener;Landroid/os/Handler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/android/gtscell/RemoteCallback;


# direct methods
.method public constructor <init>(Lcom/samsung/android/gtscell/RemoteCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/samsung/android/gtscell/RemoteCallback$1;->this$0:Lcom/samsung/android/gtscell/RemoteCallback;

    invoke-direct {p0}, Lcom/samsung/android/gtscell/IRemoteCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public sendResult(Landroid/os/Bundle;)V
    .locals 1

    const-string v0, "data"

    invoke-static {p1, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/samsung/android/gtscell/RemoteCallback$1;->this$0:Lcom/samsung/android/gtscell/RemoteCallback;

    invoke-virtual {p0, p1}, Lcom/samsung/android/gtscell/RemoteCallback;->sendResult(Landroid/os/Bundle;)V

    return-void
.end method
