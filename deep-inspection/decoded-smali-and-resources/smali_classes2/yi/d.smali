.class public final Lyi/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lyi/m;


# instance fields
.field public final a:Lyi/c;


# direct methods
.method public constructor <init>(Lyi/i;I)V
    .locals 1

    const/4 v0, 0x1

    if-eq p2, v0, :cond_0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p2, Lyi/c;

    const/4 v0, 0x0

    invoke-direct {p2, p1, v0}, Lyi/c;-><init>(Lyi/i;I)V

    iput-object p2, p0, Lyi/d;->a:Lyi/c;

    return-void

    :cond_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p2, Lyi/c;

    invoke-direct {p2, p1, v0}, Lyi/c;-><init>(Lyi/i;I)V

    iput-object p2, p0, Lyi/d;->a:Lyi/c;

    return-void
.end method
