.class public final Landroidx/datastore/preferences/protobuf/p1;
.super Ljava/util/AbstractList;
.source "SourceFile"

# interfaces
.implements Landroidx/datastore/preferences/protobuf/g0;
.implements Ljava/util/RandomAccess;


# instance fields
.field public final e:Landroidx/datastore/preferences/protobuf/g0;


# direct methods
.method public constructor <init>(Landroidx/datastore/preferences/protobuf/g0;)V
    .locals 0

    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    iput-object p1, p0, Landroidx/datastore/preferences/protobuf/p1;->e:Landroidx/datastore/preferences/protobuf/g0;

    return-void
.end method


# virtual methods
.method public final get(I)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Landroidx/datastore/preferences/protobuf/p1;->e:Landroidx/datastore/preferences/protobuf/g0;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public final h(Landroidx/datastore/preferences/protobuf/h;)V
    .locals 0

    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public final i()Ljava/util/List;
    .locals 0

    iget-object p0, p0, Landroidx/datastore/preferences/protobuf/p1;->e:Landroidx/datastore/preferences/protobuf/g0;

    invoke-interface {p0}, Landroidx/datastore/preferences/protobuf/g0;->i()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final iterator()Ljava/util/Iterator;
    .locals 1

    new-instance v0, Landroidx/datastore/preferences/protobuf/o1;

    invoke-direct {v0, p0}, Landroidx/datastore/preferences/protobuf/o1;-><init>(Landroidx/datastore/preferences/protobuf/p1;)V

    return-object v0
.end method

.method public final listIterator(I)Ljava/util/ListIterator;
    .locals 1

    new-instance v0, Landroidx/datastore/preferences/protobuf/n1;

    invoke-direct {v0, p0, p1}, Landroidx/datastore/preferences/protobuf/n1;-><init>(Landroidx/datastore/preferences/protobuf/p1;I)V

    return-object v0
.end method

.method public final p()Landroidx/datastore/preferences/protobuf/g0;
    .locals 0

    return-object p0
.end method

.method public final r(I)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Landroidx/datastore/preferences/protobuf/p1;->e:Landroidx/datastore/preferences/protobuf/g0;

    invoke-interface {p0, p1}, Landroidx/datastore/preferences/protobuf/g0;->r(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final size()I
    .locals 0

    iget-object p0, p0, Landroidx/datastore/preferences/protobuf/p1;->e:Landroidx/datastore/preferences/protobuf/g0;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method
