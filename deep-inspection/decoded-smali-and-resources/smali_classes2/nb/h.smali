.class public final Lnb/h;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ln8/b;

.field public final b:Lla/f;


# direct methods
.method public constructor <init>(Lnb/l;Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ln8/b;

    const/4 v1, 0x4

    invoke-direct {v0, v1, p1}, Ln8/b;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, Lnb/h;->a:Ln8/b;

    new-instance v0, Lla/f;

    const/4 v1, 0x3

    invoke-direct {v0, v1, p1, p2}, Lla/f;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iput-object v0, p0, Lnb/h;->b:Lla/f;

    return-void
.end method
