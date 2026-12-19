.class public abstract Lt5/j;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:[Lt5/g;


# direct methods
.method public static constructor <clinit>()V
    .locals 4

    const/4 v0, 0x2

    new-array v0, v0, [Lt5/g;

    new-instance v1, Lt5/k;

    const-string v2, "0\u0082\u0004C0\u0082\u0003+\u00a0\u0003\u0002\u0001\u0002\u0002\t\u0000\u00c2\u00e0\u0087FdJ0\u008d0"

    invoke-static {v2}, Lt5/g;->a0(Ljava/lang/String;)[B

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {v1, v3, v2}, Lt5/k;-><init>(I[B)V

    aput-object v1, v0, v3

    new-instance v1, Lt5/k;

    const-string v2, "0\u0082\u0004\u00a80\u0082\u0003\u0090\u00a0\u0003\u0002\u0001\u0002\u0002\t\u0000\u00d5\u0085\u00b8l}\u00d3N\u00f50"

    invoke-static {v2}, Lt5/g;->a0(Ljava/lang/String;)[B

    move-result-object v2

    const/4 v3, 0x1

    invoke-direct {v1, v3, v2}, Lt5/k;-><init>(I[B)V

    aput-object v1, v0, v3

    sput-object v0, Lt5/j;->a:[Lt5/g;

    return-void
.end method
