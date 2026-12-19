.class public final Lcn/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Iterator;
.implements Lvm/a;


# instance fields
.field public final synthetic e:I

.field public h:I

.field public i:Ljava/lang/Object;

.field public final synthetic j:Lcn/i;


# direct methods
.method public constructor <init>(Lcn/i;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lcn/h;->e:I

    .line 1
    iput-object p1, p0, Lcn/h;->j:Lcn/i;

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iget-object p1, p1, Lcn/i;->b:Ljava/lang/Object;

    check-cast p1, Lcn/j;

    .line 4
    invoke-interface {p1}, Lcn/j;->iterator()Ljava/util/Iterator;

    move-result-object p1

    iput-object p1, p0, Lcn/h;->i:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lcn/i;I)V
    .locals 0

    const/4 p2, 0x0

    iput p2, p0, Lcn/h;->e:I

    .line 5
    iput-object p1, p0, Lcn/h;->j:Lcn/i;

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, -0x2

    .line 7
    iput p1, p0, Lcn/h;->h:I

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    iget v0, p0, Lcn/h;->h:I

    const/4 v1, -0x2

    iget-object v2, p0, Lcn/h;->j:Lcn/i;

    if-ne v0, v1, :cond_0

    iget-object v0, v2, Lcn/i;->b:Ljava/lang/Object;

    check-cast v0, Lum/a;

    invoke-interface {v0}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, v2, Lcn/i;->c:Ljava/lang/Object;

    check-cast v0, Lum/c;

    iget-object v1, p0, Lcn/h;->i:Ljava/lang/Object;

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    iput-object v0, p0, Lcn/h;->i:Ljava/lang/Object;

    if-nez v0, :cond_1

    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    const/4 v0, 0x1

    :goto_1
    iput v0, p0, Lcn/h;->h:I

    return-void
.end method

.method public final hasNext()Z
    .locals 1

    iget v0, p0, Lcn/h;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    iget v0, p0, Lcn/h;->h:I

    if-gez v0, :cond_0

    invoke-virtual {p0}, Lcn/h;->a()V

    :cond_0
    iget p0, p0, Lcn/h;->h:I

    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0

    :goto_1
    iget-object p0, p0, Lcn/h;->i:Ljava/lang/Object;

    check-cast p0, Ljava/util/Iterator;

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final next()Ljava/lang/Object;
    .locals 3

    iget v0, p0, Lcn/h;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget v0, p0, Lcn/h;->h:I

    if-gez v0, :cond_0

    invoke-virtual {p0}, Lcn/h;->a()V

    :cond_0
    iget v0, p0, Lcn/h;->h:I

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcn/h;->i:Ljava/lang/Object;

    const-string v1, "null cannot be cast to non-null type T of kotlin.sequences.GeneratorSequence"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, -0x1

    iput v1, p0, Lcn/h;->h:I

    return-object v0

    :cond_1
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0

    :goto_0
    iget-object v0, p0, Lcn/h;->j:Lcn/i;

    iget-object v0, v0, Lcn/i;->c:Ljava/lang/Object;

    check-cast v0, Lum/e;

    iget v1, p0, Lcn/h;->h:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcn/h;->h:I

    if-ltz v1, :cond_2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object p0, p0, Lcn/h;->i:Ljava/lang/Object;

    check-cast p0, Ljava/util/Iterator;

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    invoke-interface {v0, v1, p0}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_2
    invoke-static {}, Luh/a;->k0()V

    const/4 p0, 0x0

    throw p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final remove()V
    .locals 1

    iget p0, p0, Lcn/h;->e:I

    const-string v0, "Operation is not supported for read-only collection"

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0

    :goto_0
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
