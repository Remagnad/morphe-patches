.class public final Lcom/google/gson/internal/h;
.super Lcom/google/gson/internal/j;
.source "SourceFile"


# instance fields
.field public final synthetic k:I


# direct methods
.method public constructor <init>(Lcom/google/gson/internal/i;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lcom/google/gson/internal/h;->k:I

    .line 1
    iget-object p1, p1, Lcom/google/gson/internal/i;->h:Ljava/util/AbstractMap;

    check-cast p1, Lcom/google/gson/internal/l;

    invoke-direct {p0, p1}, Lcom/google/gson/internal/j;-><init>(Lcom/google/gson/internal/l;)V

    return-void
.end method

.method public constructor <init>(Lcom/google/gson/internal/i;I)V
    .locals 0

    const/4 p2, 0x1

    iput p2, p0, Lcom/google/gson/internal/h;->k:I

    .line 2
    iget-object p1, p1, Lcom/google/gson/internal/i;->h:Ljava/util/AbstractMap;

    check-cast p1, Lcom/google/gson/internal/l;

    invoke-direct {p0, p1}, Lcom/google/gson/internal/j;-><init>(Lcom/google/gson/internal/l;)V

    return-void
.end method


# virtual methods
.method public final next()Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lcom/google/gson/internal/h;->k:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p0}, Lcom/google/gson/internal/j;->a()Lcom/google/gson/internal/k;

    move-result-object p0

    return-object p0

    :goto_0
    invoke-virtual {p0}, Lcom/google/gson/internal/j;->a()Lcom/google/gson/internal/k;

    move-result-object p0

    iget-object p0, p0, Lcom/google/gson/internal/k;->l:Ljava/lang/Object;

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
