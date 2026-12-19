.class public final Lyb/e;
.super Lyb/d;
.source "SourceFile"


# instance fields
.field public final C:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowBounds"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lyb/d;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    iget p1, p0, Lyb/f;->c:I

    const p2, 0x7f090256

    invoke-virtual {p0, p2, p1}, Lyb/f;->p(II)I

    move-result p1

    iput p1, p0, Lyb/e;->C:I

    return-void
.end method


# virtual methods
.method public final h()I
    .locals 0

    iget p0, p0, Lyb/e;->C:I

    return p0
.end method
