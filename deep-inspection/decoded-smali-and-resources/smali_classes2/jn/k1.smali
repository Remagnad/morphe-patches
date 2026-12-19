.class public final Ljn/k1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lgn/b;


# static fields
.field public static final b:Ljn/k1;


# instance fields
.field public final synthetic a:Ljn/r;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljn/k1;

    invoke-direct {v0}, Ljn/k1;-><init>()V

    sput-object v0, Ljn/k1;->b:Ljn/k1;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljn/r;

    invoke-direct {v0}, Ljn/r;-><init>()V

    iput-object v0, p0, Ljn/k1;->a:Ljn/r;

    return-void
.end method


# virtual methods
.method public final deserialize(Lin/c;)Ljava/lang/Object;
    .locals 1

    const-string v0, "decoder"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Ljn/k1;->a:Ljn/r;

    invoke-virtual {p0, p1}, Ljn/r;->deserialize(Lin/c;)Ljava/lang/Object;

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final getDescriptor()Lhn/g;
    .locals 0

    iget-object p0, p0, Ljn/k1;->a:Ljn/r;

    invoke-virtual {p0}, Ljn/r;->getDescriptor()Lhn/g;

    move-result-object p0

    return-object p0
.end method

.method public final serialize(Lin/d;Ljava/lang/Object;)V
    .locals 1

    check-cast p2, Lmm/n;

    const-string v0, "encoder"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "value"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Ljn/k1;->a:Ljn/r;

    invoke-virtual {p0, p1, p2}, Ljn/r;->serialize(Lin/d;Ljava/lang/Object;)V

    return-void
.end method
