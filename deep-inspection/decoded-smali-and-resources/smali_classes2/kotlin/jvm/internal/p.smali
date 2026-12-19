.class public abstract Lkotlin/jvm/internal/p;
.super Lkotlin/jvm/internal/u;
.source "SourceFile"

# interfaces
.implements Lbn/k;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lkotlin/jvm/internal/u;-><init>(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public computeReflected()Lbn/b;
    .locals 1

    sget-object v0, Lkotlin/jvm/internal/a0;->a:Lkotlin/jvm/internal/b0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object p0
.end method

.method public getDelegate()Ljava/lang/Object;
    .locals 0

    invoke-virtual {p0}, Lkotlin/jvm/internal/u;->getReflected()Lbn/o;

    move-result-object p0

    check-cast p0, Lbn/k;

    invoke-interface {p0}, Lbn/k;->getDelegate()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getGetter()Lbn/i;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lkotlin/jvm/internal/p;->getGetter()Lbn/j;

    const/4 p0, 0x0

    return-object p0
.end method

.method public getGetter()Lbn/j;
    .locals 0

    .line 2
    invoke-virtual {p0}, Lkotlin/jvm/internal/u;->getReflected()Lbn/o;

    move-result-object p0

    check-cast p0, Lbn/k;

    invoke-interface {p0}, Lbn/k;->getGetter()Lbn/j;

    const/4 p0, 0x0

    return-object p0
.end method

.method public invoke()Ljava/lang/Object;
    .locals 0

    invoke-interface {p0}, Lbn/k;->get()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
