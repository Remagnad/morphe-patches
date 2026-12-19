.class public final Lhc/j2;
.super Landroidx/recyclerview/widget/i0;
.source "SourceFile"


# instance fields
.field public final synthetic c:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    iput p1, p0, Lhc/j2;->c:I

    invoke-direct {p0}, Landroidx/recyclerview/widget/i0;-><init>()V

    return-void
.end method


# virtual methods
.method public final c(I)I
    .locals 1

    iget p0, p0, Lhc/j2;->c:I

    const/4 v0, 0x4

    if-gt p0, v0, :cond_1

    const/4 p0, 0x3

    if-ge p1, p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x2

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method
