.class public final synthetic Lie/e;
.super Lkotlin/jvm/internal/q;
.source "SourceFile"


# direct methods
.method public constructor <init>(Lie/f;)V
    .locals 6

    const-class v2, Lie/f;

    const-string v3, "isScrolling"

    const-string v4, "isScrolling()Z"

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lie/f;

    iget-boolean p0, p0, Lie/f;->n:Z

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
