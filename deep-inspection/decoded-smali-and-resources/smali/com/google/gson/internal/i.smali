.class public Lcom/google/gson/internal/i;
.super Ljava/util/AbstractSet;
.source "SourceFile"


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/util/AbstractMap;


# direct methods
.method public synthetic constructor <init>(Landroidx/datastore/preferences/protobuf/f1;)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, Lcom/google/gson/internal/i;->e:I

    .line 2
    invoke-direct {p0, p1, v0}, Lcom/google/gson/internal/i;-><init>(Ljava/util/AbstractMap;I)V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/AbstractMap;I)V
    .locals 0

    .line 1
    iput p2, p0, Lcom/google/gson/internal/i;->e:I

    iput-object p1, p0, Lcom/google/gson/internal/i;->h:Ljava/util/AbstractMap;

    invoke-direct {p0}, Ljava/util/AbstractSet;-><init>()V

    return-void
.end method


# virtual methods
.method public final add(Ljava/lang/Object;)Z
    .locals 1

    iget v0, p0, Lcom/google/gson/internal/i;->e:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :pswitch_0
    check-cast p1, Ljava/util/Map$Entry;

    invoke-virtual {p0, p1}, Lcom/google/gson/internal/i;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/google/gson/internal/i;->h:Ljava/util/AbstractMap;

    check-cast p0, Landroidx/datastore/preferences/protobuf/f1;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Comparable;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Landroidx/datastore/preferences/protobuf/f1;->m(Ljava/lang/Comparable;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_0
    .end packed-switch
.end method

.method public final clear()V
    .locals 1

    iget v0, p0, Lcom/google/gson/internal/i;->e:I

    iget-object p0, p0, Lcom/google/gson/internal/i;->h:Ljava/util/AbstractMap;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Lcom/google/gson/internal/l;

    invoke-virtual {p0}, Lcom/google/gson/internal/l;->clear()V

    return-void

    :pswitch_1
    check-cast p0, Lcom/google/gson/internal/l;

    invoke-virtual {p0}, Lcom/google/gson/internal/l;->clear()V

    return-void

    :goto_0
    check-cast p0, Landroidx/datastore/preferences/protobuf/f1;

    invoke-virtual {p0}, Landroidx/datastore/preferences/protobuf/f1;->c()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final contains(Ljava/lang/Object;)Z
    .locals 3

    iget v0, p0, Lcom/google/gson/internal/i;->e:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    iget-object p0, p0, Lcom/google/gson/internal/i;->h:Ljava/util/AbstractMap;

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    check-cast p0, Lcom/google/gson/internal/l;

    invoke-virtual {p0, p1}, Lcom/google/gson/internal/l;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :pswitch_1
    instance-of v0, p1, Ljava/util/Map$Entry;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/google/gson/internal/l;

    check-cast p1, Ljava/util/Map$Entry;

    invoke-virtual {p0, p1}, Lcom/google/gson/internal/l;->b(Ljava/util/Map$Entry;)Lcom/google/gson/internal/k;

    move-result-object p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    return v1

    :goto_1
    check-cast p1, Ljava/util/Map$Entry;

    check-cast p0, Landroidx/datastore/preferences/protobuf/f1;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/datastore/preferences/protobuf/f1;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    if-eq p0, p1, :cond_2

    if-eqz p0, :cond_1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_2

    :cond_1
    move v1, v2

    :cond_2
    :goto_2
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 2

    iget v0, p0, Lcom/google/gson/internal/i;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    new-instance v0, Lcom/google/gson/internal/h;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/google/gson/internal/h;-><init>(Lcom/google/gson/internal/i;I)V

    return-object v0

    :pswitch_1
    new-instance v0, Lcom/google/gson/internal/h;

    invoke-direct {v0, p0}, Lcom/google/gson/internal/h;-><init>(Lcom/google/gson/internal/i;)V

    return-object v0

    :goto_0
    new-instance v0, Landroidx/datastore/preferences/protobuf/j1;

    iget-object p0, p0, Lcom/google/gson/internal/i;->h:Ljava/util/AbstractMap;

    check-cast p0, Landroidx/datastore/preferences/protobuf/f1;

    invoke-direct {v0, p0}, Landroidx/datastore/preferences/protobuf/j1;-><init>(Landroidx/datastore/preferences/protobuf/f1;)V

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final remove(Ljava/lang/Object;)Z
    .locals 4

    iget v0, p0, Lcom/google/gson/internal/i;->e:I

    const/4 v1, 0x1

    iget-object v2, p0, Lcom/google/gson/internal/i;->h:Ljava/util/AbstractMap;

    const/4 v3, 0x0

    packed-switch v0, :pswitch_data_0

    goto :goto_4

    :pswitch_0
    check-cast v2, Lcom/google/gson/internal/l;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz p1, :cond_0

    :try_start_0
    invoke-virtual {v2, p1, v3}, Lcom/google/gson/internal/l;->a(Ljava/lang/Object;Z)Lcom/google/gson/internal/k;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    invoke-virtual {v2, p0, v1}, Lcom/google/gson/internal/l;->d(Lcom/google/gson/internal/k;Z)V

    :cond_1
    if-eqz p0, :cond_2

    goto :goto_1

    :cond_2
    move v1, v3

    :goto_1
    return v1

    :pswitch_1
    instance-of p0, p1, Ljava/util/Map$Entry;

    if-nez p0, :cond_3

    goto :goto_2

    :cond_3
    check-cast v2, Lcom/google/gson/internal/l;

    check-cast p1, Ljava/util/Map$Entry;

    invoke-virtual {v2, p1}, Lcom/google/gson/internal/l;->b(Ljava/util/Map$Entry;)Lcom/google/gson/internal/k;

    move-result-object p0

    if-nez p0, :cond_4

    :goto_2
    move v1, v3

    goto :goto_3

    :cond_4
    invoke-virtual {v2, p0, v1}, Lcom/google/gson/internal/l;->d(Lcom/google/gson/internal/k;Z)V

    :goto_3
    return v1

    :goto_4
    check-cast p1, Ljava/util/Map$Entry;

    invoke-virtual {p0, p1}, Lcom/google/gson/internal/i;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5

    check-cast v2, Landroidx/datastore/preferences/protobuf/f1;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v2, p0}, Landroidx/datastore/preferences/protobuf/f1;->n(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5

    :cond_5
    move v1, v3

    :goto_5
    return v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final size()I
    .locals 1

    iget v0, p0, Lcom/google/gson/internal/i;->e:I

    iget-object p0, p0, Lcom/google/gson/internal/i;->h:Ljava/util/AbstractMap;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Lcom/google/gson/internal/l;

    iget p0, p0, Lcom/google/gson/internal/l;->j:I

    return p0

    :pswitch_1
    check-cast p0, Lcom/google/gson/internal/l;

    iget p0, p0, Lcom/google/gson/internal/l;->j:I

    return p0

    :goto_0
    check-cast p0, Landroidx/datastore/preferences/protobuf/f1;

    invoke-virtual {p0}, Landroidx/datastore/preferences/protobuf/f1;->p()I

    move-result p0

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
