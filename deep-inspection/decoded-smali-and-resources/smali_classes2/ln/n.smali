.class public abstract Lln/n;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Ljava/util/Set;


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x4

    new-array v0, v0, [Lhn/g;

    sget-object v1, Ljn/h1;->a:Ljn/y;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Ljn/i1;->a:Ljn/y;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Ljn/g1;->a:Ljn/y;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Ljn/j1;->a:Ljn/y;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    invoke-static {v0}, Ltm/a;->s0([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lln/n;->a:Ljava/util/Set;

    return-void
.end method
