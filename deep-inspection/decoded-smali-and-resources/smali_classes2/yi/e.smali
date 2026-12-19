.class public final Lyi/e;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:Lyi/i;


# direct methods
.method public constructor <init>(Lyi/i;)V
    .locals 0

    iput-object p1, p0, Lyi/e;->e:Lyi/i;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 7

    iget-object v0, p0, Lyi/e;->e:Lyi/i;

    sget-object v1, Lyi/i;->E:Lcom/honeyspace/sdk/AppScreen$OpenFolder;

    const-wide/16 v2, 0x12c

    const/4 v4, 0x0

    const/4 v5, 0x4

    const/4 v6, 0x0

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/sdk/Honey$DefaultImpls;->doOnStateChangeStart$default(Lcom/honeyspace/sdk/Honey;Lcom/honeyspace/sdk/HoneyState;JZILjava/lang/Object;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
