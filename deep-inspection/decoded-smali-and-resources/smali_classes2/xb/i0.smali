.class public final synthetic Lxb/i0;
.super Lkotlin/jvm/internal/j;
.source "SourceFile"

# interfaces
.implements Lum/e;


# direct methods
.method public constructor <init>(Lxb/m0;)V
    .locals 6

    const/4 v1, 0x2

    const-class v3, Lxb/m0;

    const-string v4, "updateResourceData"

    const-string v5, "updateResourceData(Ljava/lang/String;I)V"

    move-object v0, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/j;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lxb/m0;

    iget-object p0, p0, Lxb/m0;->x:Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;

    if-eqz p0, :cond_0

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_0
    const-string p0, "homeView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method
