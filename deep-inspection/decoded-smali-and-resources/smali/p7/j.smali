.class public final Lp7/j;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lg/b;

.field public final b:Lw6/f;

.field public final c:I


# direct methods
.method public constructor <init>(Lw6/f;)V
    .locals 1

    sget-object v0, Lp7/c;->b:Lp7/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lp7/j;->b:Lw6/f;

    iput-object v0, p0, Lp7/j;->a:Lg/b;

    const p1, 0x7fffffff

    iput p1, p0, Lp7/j;->c:I

    return-void
.end method

.method public static a(C)Lp7/j;
    .locals 3

    new-instance v0, Lp7/a;

    invoke-direct {v0, p0}, Lp7/a;-><init>(C)V

    new-instance p0, Lp7/j;

    new-instance v1, Lw6/f;

    const/4 v2, 0x2

    invoke-direct {v1, v2, v0}, Lw6/f;-><init>(ILjava/lang/Object;)V

    invoke-direct {p0, v1}, Lp7/j;-><init>(Lw6/f;)V

    return-object p0
.end method
