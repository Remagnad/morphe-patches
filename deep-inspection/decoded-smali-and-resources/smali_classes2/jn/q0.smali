.class public final Ljn/q0;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljn/r0;


# direct methods
.method public synthetic constructor <init>(Ljn/r0;I)V
    .locals 0

    iput p2, p0, Ljn/q0;->e:I

    iput-object p1, p0, Ljn/q0;->h:Ljn/r0;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 5

    iget v0, p0, Ljn/q0;->e:I

    const/4 v1, 0x0

    iget-object p0, p0, Ljn/q0;->h:Ljn/r0;

    packed-switch v0, :pswitch_data_0

    goto :goto_2

    :pswitch_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iget-object p0, p0, Ljn/r0;->b:[Ljava/lang/String;

    array-length v2, p0

    :goto_0
    if-ge v1, v2, :cond_0

    aget-object v3, p0, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0

    :pswitch_1
    iget-object p0, p0, Ljn/r0;->j:Ljn/v;

    if-eqz p0, :cond_1

    invoke-interface {p0}, Ljn/v;->childSerializers()[Lgn/b;

    move-result-object p0

    if-eqz p0, :cond_1

    goto :goto_1

    :cond_1
    new-array p0, v1, [Lgn/b;

    :goto_1
    return-object p0

    :pswitch_2
    invoke-virtual {p0}, Ljn/r0;->j()[Lhn/g;

    move-result-object v0

    invoke-static {p0, v0}, Lt5/f;->u(Lhn/g;[Lhn/g;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :goto_2
    iget-object p0, p0, Ljn/r0;->j:Ljn/v;

    if-eqz p0, :cond_2

    invoke-interface {p0}, Ljn/v;->typeParametersSerializers()[Lgn/b;

    move-result-object p0

    if-eqz p0, :cond_2

    new-instance v0, Ljava/util/ArrayList;

    array-length v2, p0

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    array-length v2, p0

    :goto_3
    if-ge v1, v2, :cond_3

    aget-object v3, p0, v1

    invoke-interface {v3}, Lgn/b;->getDescriptor()Lhn/g;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_2
    const/4 v0, 0x0

    :cond_3
    invoke-static {v0}, Ltm/a;->n(Ljava/util/List;)[Lhn/g;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
