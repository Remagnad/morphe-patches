.class public final Lw1/b;
.super Lf/p;
.source "SourceFile"


# direct methods
.method public constructor <init>(Landroidx/fragment/app/d0;)V
    .locals 1

    .line 1
    invoke-static {p1}, Lk9/a;->a0(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x7f140401

    goto :goto_0

    :cond_0
    const v0, 0x7f1403fe

    :goto_0
    invoke-direct {p0, p1, v0}, Lf/p;-><init>(Landroid/content/Context;I)V

    return-void
.end method

.method public constructor <init>(Landroidx/fragment/app/d0;I)V
    .locals 0

    .line 2
    invoke-static {p1}, Lk9/a;->a0(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_0

    const p2, 0x7f140401

    goto :goto_0

    :cond_0
    const p2, 0x7f1403fe

    :goto_0
    invoke-direct {p0, p1, p2}, Lf/p;-><init>(Landroid/content/Context;I)V

    return-void
.end method
