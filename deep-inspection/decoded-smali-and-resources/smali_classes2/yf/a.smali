.class public final Lyf/a;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final d:Loc/a;

.field public static volatile e:Lyf/a;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lmm/j;

.field public final c:Lmm/j;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Loc/a;

    invoke-direct {v0}, Loc/a;-><init>()V

    sput-object v0, Lyf/a;->d:Loc/a;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lyf/a;->a:Landroid/content/Context;

    new-instance v0, Lie/a1;

    const/16 v1, 0x16

    invoke-direct {v0, p1, v1}, Lie/a1;-><init>(Landroid/content/Context;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    new-instance v0, Lie/a1;

    const/16 v1, 0x12

    invoke-direct {v0, p1, v1}, Lie/a1;-><init>(Landroid/content/Context;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    new-instance v0, Lie/a1;

    const/16 v1, 0x15

    invoke-direct {v0, p1, v1}, Lie/a1;-><init>(Landroid/content/Context;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    new-instance v0, Lie/a1;

    const/16 v1, 0x18

    invoke-direct {v0, p1, v1}, Lie/a1;-><init>(Landroid/content/Context;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lyf/a;->b:Lmm/j;

    new-instance v0, Lie/a1;

    const/16 v1, 0x14

    invoke-direct {v0, p1, v1}, Lie/a1;-><init>(Landroid/content/Context;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    new-instance v0, Lie/a1;

    const/16 v1, 0x13

    invoke-direct {v0, p1, v1}, Lie/a1;-><init>(Landroid/content/Context;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lyf/a;->c:Lmm/j;

    new-instance v0, Lie/a1;

    const/16 v1, 0x17

    invoke-direct {v0, p1, v1}, Lie/a1;-><init>(Landroid/content/Context;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    new-instance p1, Lgf/a;

    const/16 v0, 0xa

    invoke-direct {p1, v0, p0}, Lgf/a;-><init>(ILjava/lang/Object;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    return-void
.end method
