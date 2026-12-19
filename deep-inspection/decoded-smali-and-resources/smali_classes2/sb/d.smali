.class public final Lsb/d;
.super Lsb/c;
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

    invoke-direct {p0, p1, p2}, Lsb/c;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    iget p1, p0, Lsb/f;->d:I

    const p2, 0x7f0901bf

    invoke-virtual {p0, p2, p1}, Lsb/f;->m(II)I

    move-result p1

    iput p1, p0, Lsb/d;->C:I

    return-void
.end method


# virtual methods
.method public final j()I
    .locals 0

    iget p0, p0, Lsb/d;->C:I

    return p0
.end method
