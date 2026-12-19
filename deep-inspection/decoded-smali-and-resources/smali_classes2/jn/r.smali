.class public final Ljn/r;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lgn/b;


# instance fields
.field public final synthetic a:I

.field public final b:Lhn/h;

.field public final c:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 1
    sget-object v0, Lmm/n;->a:Lmm/n;

    const/4 v1, 0x1

    .line 2
    iput v1, p0, Ljn/r;->a:I

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Ljn/r;->c:Ljava/lang/Object;

    .line 4
    sget-object v0, Lhn/l;->d:Lhn/l;

    const/4 v1, 0x0

    new-array v1, v1, [Lhn/g;

    .line 5
    sget-object v2, Ldn/i;->i:Ldn/i;

    const-string v3, "kotlin.Unit"

    invoke-static {v3, v0, v1, v2}, Lzn/a;->f(Ljava/lang/String;Lhn/k;[Lhn/g;Lum/c;)Lhn/h;

    move-result-object v0

    .line 6
    iput-object v0, p0, Ljn/r;->b:Lhn/h;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;[Ljava/lang/Enum;)V
    .locals 3

    const/4 v0, 0x0

    iput v0, p0, Ljn/r;->a:I

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Ljn/r;->c:Ljava/lang/Object;

    .line 8
    sget-object p2, Lhn/j;->a:Lhn/j;

    new-instance v1, Lof/h1;

    const/4 v2, 0x3

    invoke-direct {v1, v2, p0, p1}, Lof/h1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    new-array v0, v0, [Lhn/g;

    invoke-static {p1, p2, v0, v1}, Lzn/a;->f(Ljava/lang/String;Lhn/k;[Lhn/g;Lum/c;)Lhn/h;

    move-result-object p1

    iput-object p1, p0, Ljn/r;->b:Lhn/h;

    return-void
.end method


# virtual methods
.method public final deserialize(Lin/c;)Ljava/lang/Object;
    .locals 3

    iget-object v0, p0, Ljn/r;->b:Lhn/h;

    iget v1, p0, Ljn/r;->a:I

    iget-object p0, p0, Ljn/r;->c:Ljava/lang/Object;

    const-string v2, "decoder"

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1, v0}, Lin/c;->m(Lhn/g;)I

    move-result p1

    check-cast p0, [Ljava/lang/Enum;

    array-length v1, p0

    if-ltz p1, :cond_0

    if-le v1, p1, :cond_0

    aget-object p0, p0, p1

    return-object p0

    :cond_0
    new-instance v1, Lgn/g;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " is not among valid "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, v0, Lhn/h;->h:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " enum values, values size is "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length p0, p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Lgn/g;-><init>(Ljava/lang/String;)V

    throw v1

    :goto_0
    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1, v0}, Lin/c;->i(Lhn/g;)Lin/a;

    move-result-object p1

    invoke-interface {p1, v0}, Lin/a;->f(Lhn/g;)V

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final getDescriptor()Lhn/g;
    .locals 0

    iget-object p0, p0, Ljn/r;->b:Lhn/h;

    return-object p0
.end method

.method public final serialize(Lin/d;Ljava/lang/Object;)V
    .locals 4

    iget-object v0, p0, Ljn/r;->b:Lhn/h;

    iget v1, p0, Ljn/r;->a:I

    const-string v2, "value"

    const-string v3, "encoder"

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p2, Ljava/lang/Enum;

    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Ljn/r;->c:Ljava/lang/Object;

    check-cast p0, [Ljava/lang/Enum;

    invoke-static {p2, p0}, Lnm/j;->i1(Ljava/lang/Object;[Ljava/lang/Object;)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    check-cast p1, Lln/m;

    const-string p0, "enumDescriptor"

    invoke-static {v0, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, v0, Lhn/h;->b:[Ljava/lang/String;

    aget-object p0, p0, v1

    invoke-virtual {p1, p0}, Lln/m;->n(Ljava/lang/String;)V

    return-void

    :cond_0
    new-instance p1, Lgn/g;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, " is not a valid enum "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, v0, Lhn/h;->h:Ljava/lang/String;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ", must be one of "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string p2, "java.util.Arrays.toString(this)"

    invoke-static {p0, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lgn/g;-><init>(Ljava/lang/String;)V

    throw p1

    :goto_0
    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lln/m;

    invoke-virtual {p1, v0}, Lln/m;->a(Lhn/g;)Lln/m;

    move-result-object p0

    invoke-virtual {p0, v0}, Lln/m;->o(Lhn/g;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    iget v0, p0, Ljn/r;->a:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "kotlinx.serialization.internal.EnumSerializer<"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Ljn/r;->b:Lhn/h;

    iget-object p0, p0, Lhn/h;->h:Ljava/lang/String;

    const/16 v1, 0x3e

    invoke-static {v0, p0, v1}, Li4/e;->k(Ljava/lang/StringBuilder;Ljava/lang/String;C)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
