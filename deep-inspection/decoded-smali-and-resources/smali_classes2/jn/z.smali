.class public final Ljn/z;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljn/v;


# instance fields
.field public final synthetic a:Lgn/b;


# direct methods
.method public constructor <init>(Lgn/b;)V
    .locals 0

    iput-object p1, p0, Ljn/z;->a:Lgn/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final childSerializers()[Lgn/b;
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [Lgn/b;

    const/4 v1, 0x0

    iget-object p0, p0, Ljn/z;->a:Lgn/b;

    aput-object p0, v0, v1

    return-object v0
.end method

.method public final deserialize(Lin/c;)Ljava/lang/Object;
    .locals 0

    const-string p0, "decoder"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "unsupported"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final getDescriptor()Lhn/g;
    .locals 1

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "unsupported"

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final serialize(Lin/d;Ljava/lang/Object;)V
    .locals 0

    const-string p0, "encoder"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "unsupported"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final typeParametersSerializers()[Lgn/b;
    .locals 0

    sget-object p0, Luh/a;->m:[Lgn/b;

    return-object p0
.end method
