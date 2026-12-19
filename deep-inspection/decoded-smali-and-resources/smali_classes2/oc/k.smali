.class public final Loc/k;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Loc/j;

.field public final b:Loc/j;

.field public final c:Ln8/b;


# direct methods
.method public constructor <init>(Loc/s;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Loc/j;

    const/4 v1, 0x1

    invoke-direct {v0, p1, v1}, Loc/j;-><init>(Loc/s;I)V

    iput-object v0, p0, Loc/k;->a:Loc/j;

    new-instance v0, Loc/j;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Loc/j;-><init>(Loc/s;I)V

    iput-object v0, p0, Loc/k;->b:Loc/j;

    new-instance v0, Ln8/b;

    const/4 v1, 0x5

    invoke-direct {v0, v1, p1}, Ln8/b;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, Loc/k;->c:Ln8/b;

    return-void
.end method
