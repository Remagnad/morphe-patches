.class public final Lq7/m;
.super Lq7/a;
.source "SourceFile"


# instance fields
.field public final i:Lq7/o;


# direct methods
.method public constructor <init>(Lq7/o;I)V
    .locals 1

    invoke-virtual {p1}, Ljava/util/AbstractCollection;->size()I

    move-result v0

    invoke-direct {p0, v0, p2}, Lq7/a;-><init>(II)V

    iput-object p1, p0, Lq7/m;->i:Lq7/o;

    return-void
.end method
