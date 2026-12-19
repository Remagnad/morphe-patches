.class public final synthetic Lie/k1;
.super Lkotlin/jvm/internal/a;
.source "SourceFile"

# interfaces
.implements Lum/a;


# direct methods
.method public constructor <init>(Lie/f;)V
    .locals 7

    const/4 v1, 0x0

    const-class v3, Lie/f;

    const-string v4, "finishRecentsScreen"

    const-string v5, "finishRecentsScreen(ZI)V"

    const/4 v6, 0x0

    move-object v0, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v6}, Lkotlin/jvm/internal/a;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 2

    iget-object p0, p0, Lkotlin/jvm/internal/a;->receiver:Ljava/lang/Object;

    check-cast p0, Lie/f;

    const/4 v0, 0x0

    const/4 v1, 0x3

    invoke-static {p0, v0, v1}, Lie/f;->j(Lie/f;II)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
