.class public final Ls9/h0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final synthetic a:Ls9/i0;


# direct methods
.method public constructor <init>(Ls9/i0;)V
    .locals 0

    iput-object p1, p0, Ls9/h0;->a:Ls9/i0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;Landroid/net/Uri;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 8

    iget-object p0, p0, Ls9/h0;->a:Ls9/i0;

    iget-object v0, p0, Ls9/i0;->k:Lw9/d;

    const/16 v3, 0xc

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/16 v7, 0x18

    move-object v1, p1

    move-object v2, p2

    invoke-static/range {v0 .. v7}, Lw9/d;->b(Lw9/d;Landroid/content/Context;Landroid/net/Uri;ILandroid/net/Uri;ZZI)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    return-object p0
.end method
