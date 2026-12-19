.class public abstract Lw0/j;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lw0/i;

.field public static final b:Lw0/i;

.field public static final c:Lw0/i;

.field public static final d:Lw0/i;


# direct methods
.method public static constructor <clinit>()V
    .locals 4

    new-instance v0, Lw0/i;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lw0/i;-><init>(Loc/a;Z)V

    sput-object v0, Lw0/j;->a:Lw0/i;

    new-instance v0, Lw0/i;

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lw0/i;-><init>(Loc/a;Z)V

    sput-object v0, Lw0/j;->b:Lw0/i;

    new-instance v0, Lw0/i;

    sget-object v1, Loc/a;->k:Loc/a;

    invoke-direct {v0, v1, v2}, Lw0/i;-><init>(Loc/a;Z)V

    sput-object v0, Lw0/j;->c:Lw0/i;

    new-instance v0, Lw0/i;

    invoke-direct {v0, v1, v3}, Lw0/i;-><init>(Loc/a;Z)V

    sput-object v0, Lw0/j;->d:Lw0/i;

    return-void
.end method
