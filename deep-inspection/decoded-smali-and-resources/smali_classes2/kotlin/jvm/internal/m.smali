.class public final Lkotlin/jvm/internal/m;
.super Lkotlin/jvm/internal/n;
.source "SourceFile"

# interfaces
.implements Lbn/h;


# direct methods
.method public constructor <init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lkotlin/jvm/internal/c;->NO_RECEIVER:Ljava/lang/Object;

    invoke-direct {p0, v0, p1, p2, p3}, Lkotlin/jvm/internal/n;-><init>(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final computeReflected()Lbn/b;
    .locals 1

    sget-object v0, Lkotlin/jvm/internal/a0;->a:Lkotlin/jvm/internal/b0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object p0
.end method

.method public final get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    invoke-virtual {p0}, Lkotlin/jvm/internal/m;->getGetter()Lbn/l;

    const/4 p0, 0x0

    throw p0
.end method

.method public final getDelegate(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    invoke-virtual {p0}, Lkotlin/jvm/internal/u;->getReflected()Lbn/o;

    move-result-object p0

    check-cast p0, Lbn/h;

    check-cast p0, Lkotlin/jvm/internal/m;

    invoke-virtual {p0, p1}, Lkotlin/jvm/internal/m;->getDelegate(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final getGetter()Lbn/l;
    .locals 0

    invoke-virtual {p0}, Lkotlin/jvm/internal/u;->getReflected()Lbn/o;

    move-result-object p0

    check-cast p0, Lbn/h;

    check-cast p0, Lkotlin/jvm/internal/m;

    invoke-virtual {p0}, Lkotlin/jvm/internal/m;->getGetter()Lbn/l;

    const/4 p0, 0x0

    return-object p0
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    invoke-virtual {p0}, Lkotlin/jvm/internal/m;->getGetter()Lbn/l;

    const/4 p0, 0x0

    throw p0
.end method
