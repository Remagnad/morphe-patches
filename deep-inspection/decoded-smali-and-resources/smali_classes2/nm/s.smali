.class public final Lnm/s;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Iterator;
.implements Lvm/a;


# instance fields
.field public final synthetic e:I

.field public final h:Ljava/util/Iterator;

.field public i:I


# direct methods
.method public constructor <init>(Lcn/o;)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, Lnm/s;->e:I

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    iget v0, p1, Lcn/o;->b:I

    .line 8
    iput v0, p0, Lnm/s;->i:I

    .line 9
    iget-object p1, p1, Lcn/o;->a:Lcn/j;

    invoke-interface {p1}, Lcn/j;->iterator()Ljava/util/Iterator;

    move-result-object p1

    iput-object p1, p0, Lnm/s;->h:Ljava/util/Iterator;

    return-void
.end method

.method public constructor <init>(Ljava/util/Iterator;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lnm/s;->e:I

    const-string v0, "iterator"

    .line 1
    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnm/s;->h:Ljava/util/Iterator;

    return-void
.end method

.method public constructor <init>(Ly0/b1;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lnm/s;->e:I

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    iget-object p1, p1, Ly0/b1;->b:Ljava/lang/Object;

    check-cast p1, Lcn/j;

    .line 5
    invoke-interface {p1}, Lcn/j;->iterator()Ljava/util/Iterator;

    move-result-object p1

    iput-object p1, p0, Lnm/s;->h:Ljava/util/Iterator;

    return-void
.end method


# virtual methods
.method public final a()Lnm/r;
    .locals 5

    const/4 v0, 0x0

    iget v1, p0, Lnm/s;->e:I

    iget-object v2, p0, Lnm/s;->h:Ljava/util/Iterator;

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    new-instance v1, Lnm/r;

    iget v3, p0, Lnm/s;->i:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lnm/s;->i:I

    if-ltz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    invoke-direct {v1, v3, p0}, Lnm/r;-><init>(ILjava/lang/Object;)V

    return-object v1

    :cond_0
    invoke-static {}, Luh/a;->k0()V

    throw v0

    :goto_0
    new-instance v1, Lnm/r;

    iget v3, p0, Lnm/s;->i:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lnm/s;->i:I

    if-ltz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    invoke-direct {v1, v3, p0}, Lnm/r;-><init>(ILjava/lang/Object;)V

    return-object v1

    :cond_1
    invoke-static {}, Luh/a;->k0()V

    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final hasNext()Z
    .locals 2

    iget v0, p0, Lnm/s;->e:I

    iget-object v1, p0, Lnm/s;->h:Ljava/util/Iterator;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    return p0

    :pswitch_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    return p0

    :goto_0
    iget p0, p0, Lnm/s;->i:I

    if-lez p0, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_1

    :cond_0
    const/4 p0, 0x0

    :goto_1
    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final next()Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lnm/s;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p0}, Lnm/s;->a()Lnm/r;

    move-result-object p0

    return-object p0

    :pswitch_1
    invoke-virtual {p0}, Lnm/s;->a()Lnm/r;

    move-result-object p0

    return-object p0

    :goto_0
    iget v0, p0, Lnm/s;->i:I

    if-eqz v0, :cond_0

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lnm/s;->i:I

    iget-object p0, p0, Lnm/s;->h:Ljava/util/Iterator;

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final remove()V
    .locals 1

    iget p0, p0, Lnm/s;->e:I

    const-string v0, "Operation is not supported for read-only collection"

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0

    :goto_0
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
