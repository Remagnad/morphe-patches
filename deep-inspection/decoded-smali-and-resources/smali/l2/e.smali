.class public final Ll2/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ll2/d;


# instance fields
.field public final a:Li2/b;

.field public final b:Lk2/f;

.field public final c:Lmm/j;

.field public final d:Landroid/support/v4/media/n;


# direct methods
.method public constructor <init>(Li2/d;Lk2/f;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll2/e;->a:Li2/b;

    iput-object p2, p0, Ll2/e;->b:Lk2/f;

    new-instance p1, Lg1/y;

    const/4 p2, 0x3

    invoke-direct {p1, p2, p0}, Lg1/y;-><init>(ILjava/lang/Object;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Ll2/e;->c:Lmm/j;

    new-instance p1, Landroid/support/v4/media/n;

    invoke-direct {p1, p0}, Landroid/support/v4/media/n;-><init>(Ll2/e;)V

    iput-object p1, p0, Ll2/e;->d:Landroid/support/v4/media/n;

    return-void
.end method
