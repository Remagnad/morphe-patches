.class final Lcom/honeyspace/common/utils/BroadcastDispatcher$removeToken$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/common/utils/BroadcastDispatcher;->removeToken(Lcom/honeyspace/common/utils/BroadcastToken;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/c;"
    }
.end annotation


# instance fields
.field final synthetic $token:Lcom/honeyspace/common/utils/BroadcastToken;


# direct methods
.method public constructor <init>(Lcom/honeyspace/common/utils/BroadcastToken;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher$removeToken$1;->$token:Lcom/honeyspace/common/utils/BroadcastToken;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/util/Map$Entry;)Ljava/lang/Boolean;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Lcom/honeyspace/common/utils/BroadcastDispatcher$Receiver;",
            ">;)",
            "Ljava/lang/Boolean;"
        }
    .end annotation

    const-string v0, "<name for destructuring parameter 0>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/common/utils/BroadcastDispatcher$Receiver;

    iget-object p0, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher$removeToken$1;->$token:Lcom/honeyspace/common/utils/BroadcastToken;

    invoke-virtual {p1, p0}, Lcom/honeyspace/common/utils/BroadcastDispatcher$Receiver;->removeToken(Lcom/honeyspace/common/utils/BroadcastToken;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 2
    check-cast p1, Ljava/util/Map$Entry;

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/utils/BroadcastDispatcher$removeToken$1;->invoke(Ljava/util/Map$Entry;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
