.class public final Lgn/e;
.super Ljn/b;
.source "SourceFile"


# instance fields
.field public final a:Lhn/b;

.field public final b:Lbn/c;


# direct methods
.method public constructor <init>(Lbn/c;)V
    .locals 4

    invoke-direct {p0}, Ljn/b;-><init>()V

    iput-object p1, p0, Lgn/e;->b:Lbn/c;

    sget-object v0, Lhn/c;->a:Lhn/c;

    new-instance v1, Ljc/q1;

    const/16 v2, 0x16

    invoke-direct {v1, v2, p0}, Ljc/q1;-><init>(ILjava/lang/Object;)V

    const/4 v2, 0x0

    new-array v2, v2, [Lhn/g;

    const-string v3, "kotlinx.serialization.Polymorphic"

    invoke-static {v3, v0, v2, v1}, Lzn/a;->f(Ljava/lang/String;Lhn/k;[Lhn/g;Lum/c;)Lhn/h;

    move-result-object v0

    new-instance v1, Lhn/b;

    invoke-direct {v1, v0, p1}, Lhn/b;-><init>(Lhn/h;Lbn/c;)V

    iput-object v1, p0, Lgn/e;->a:Lhn/b;

    return-void
.end method


# virtual methods
.method public final getDescriptor()Lhn/g;
    .locals 0

    iget-object p0, p0, Lgn/e;->a:Lhn/b;

    return-object p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "kotlinx.serialization.PolymorphicSerializer(baseClass: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lgn/e;->b:Lbn/c;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p0, 0x29

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
