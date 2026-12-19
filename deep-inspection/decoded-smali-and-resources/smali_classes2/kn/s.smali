.class public final Lkn/s;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lhn/g;


# static fields
.field public static final b:Ljava/lang/String;

.field public static final c:Lkn/s;


# instance fields
.field public final synthetic a:Lhn/g;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lkn/s;

    invoke-direct {v0}, Lkn/s;-><init>()V

    sput-object v0, Lkn/s;->c:Lkn/s;

    const-string v0, "kotlinx.serialization.json.JsonObject"

    sput-object v0, Lkn/s;->b:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget v0, Lbn/r;->c:I

    const-class v0, Ljava/lang/String;

    invoke-static {v0}, Lkotlin/jvm/internal/a0;->c(Ljava/lang/Class;)Lkotlin/jvm/internal/c0;

    move-result-object v0

    new-instance v1, Lbn/r;

    const/4 v2, 0x1

    invoke-direct {v1, v2, v0}, Lbn/r;-><init>(ILkotlin/jvm/internal/c0;)V

    const-class v0, Lkn/j;

    invoke-static {v0}, Lkotlin/jvm/internal/a0;->c(Ljava/lang/Class;)Lkotlin/jvm/internal/c0;

    move-result-object v0

    new-instance v3, Lbn/r;

    invoke-direct {v3, v2, v0}, Lbn/r;-><init>(ILkotlin/jvm/internal/c0;)V

    const-class v0, Ljava/util/HashMap;

    invoke-static {v0}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v0

    const/4 v4, 0x2

    new-array v4, v4, [Lbn/r;

    const/4 v5, 0x0

    aput-object v1, v4, v5

    aput-object v3, v4, v2

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    sget-object v2, Lkotlin/jvm/internal/a0;->a:Lkotlin/jvm/internal/b0;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Lkotlin/jvm/internal/c0;

    invoke-direct {v2, v0, v1}, Lkotlin/jvm/internal/c0;-><init>(Lkotlin/jvm/internal/e;Ljava/util/List;)V

    sget-object v0, Lmn/b;->a:Lmn/a;

    invoke-static {v0, v2}, Luh/a;->Y(Lmn/a;Lbn/p;)Lgn/b;

    move-result-object v0

    invoke-interface {v0}, Lgn/b;->getDescriptor()Lhn/g;

    move-result-object v0

    iput-object v0, p0, Lkn/s;->a:Lhn/g;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .locals 0

    sget-object p0, Lkn/s;->b:Ljava/lang/String;

    return-object p0
.end method

.method public final c()Z
    .locals 0

    iget-object p0, p0, Lkn/s;->a:Lhn/g;

    invoke-interface {p0}, Lhn/g;->c()Z

    move-result p0

    return p0
.end method

.method public final d(Ljava/lang/String;)I
    .locals 1

    const-string v0, "name"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lkn/s;->a:Lhn/g;

    invoke-interface {p0, p1}, Lhn/g;->d(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public final e()Lhn/k;
    .locals 0

    iget-object p0, p0, Lkn/s;->a:Lhn/g;

    invoke-interface {p0}, Lhn/g;->e()Lhn/k;

    move-result-object p0

    return-object p0
.end method

.method public final f()I
    .locals 0

    iget-object p0, p0, Lkn/s;->a:Lhn/g;

    invoke-interface {p0}, Lhn/g;->f()I

    move-result p0

    return p0
.end method

.method public final g(I)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lkn/s;->a:Lhn/g;

    invoke-interface {p0, p1}, Lhn/g;->g(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final h(I)Lhn/g;
    .locals 0

    iget-object p0, p0, Lkn/s;->a:Lhn/g;

    invoke-interface {p0, p1}, Lhn/g;->h(I)Lhn/g;

    move-result-object p0

    return-object p0
.end method
