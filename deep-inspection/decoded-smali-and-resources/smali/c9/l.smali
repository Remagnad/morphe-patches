.class public final Lc9/l;
.super Lc9/i0;
.source "SourceFile"


# instance fields
.field public final m:I

.field public final n:I

.field public o:I

.field public p:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lc9/i0;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lc9/l;->m:I

    const/4 v1, 0x3

    iput v1, p0, Lc9/l;->n:I

    iput v0, p0, Lc9/l;->o:I

    const-string v0, ""

    iput-object v0, p0, Lc9/l;->p:Ljava/lang/String;

    return-void
.end method
