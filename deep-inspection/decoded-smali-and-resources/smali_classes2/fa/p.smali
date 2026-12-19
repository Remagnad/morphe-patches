.class public final synthetic Lfa/p;
.super Lkotlin/jvm/internal/j;
.source "SourceFile"

# interfaces
.implements Lum/a;


# direct methods
.method public constructor <init>(Lfa/q;)V
    .locals 6

    const/4 v1, 0x0

    const-class v3, Lfa/q;

    const-string v4, "getAcrossGroupItem"

    const-string v5, "getAcrossGroupItem()Ljava/util/List;"

    move-object v0, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/j;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lfa/q;

    invoke-virtual {p0}, Lfa/q;->g()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
