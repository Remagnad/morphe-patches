.class public final Lg9/i0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final synthetic a:Lg9/k0;

.field public final synthetic b:Lc9/w0;

.field public final synthetic c:Lkotlinx/coroutines/channels/ProducerScope;


# direct methods
.method public constructor <init>(Lg9/k0;Lc9/w0;Lkotlinx/coroutines/channels/ProducerScope;)V
    .locals 0

    iput-object p1, p0, Lg9/i0;->a:Lg9/k0;

    iput-object p2, p0, Lg9/i0;->b:Lc9/w0;

    iput-object p3, p0, Lg9/i0;->c:Lkotlinx/coroutines/channels/ProducerScope;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(I)V
    .locals 4

    iget-object v0, p0, Lg9/i0;->a:Lg9/k0;

    iget-object v1, v0, Lg9/k0;->l:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onRequestComplete: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, p0, Lg9/i0;->c:Lkotlinx/coroutines/channels/ProducerScope;

    if-gez p1, :cond_0

    const/4 p1, 0x0

    invoke-interface {v1, p1}, Lkotlinx/coroutines/channels/SendChannel;->trySend-JP2dKIU(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    iget-object p1, v0, Lg9/f0;->h:Ljava/lang/String;

    iget-object p0, p0, Lg9/i0;->b:Lc9/w0;

    invoke-virtual {p0, p1}, Lc9/w0;->o(Ljava/lang/String;)V

    iget-object p1, p0, Lc9/w0;->e:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    iput p1, p0, Lc9/w0;->d:I

    invoke-interface {v1, p0}, Lkotlinx/coroutines/channels/SendChannel;->trySend-JP2dKIU(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
