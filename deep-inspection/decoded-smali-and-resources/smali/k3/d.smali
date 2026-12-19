.class public final Lk3/d;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Ljava/lang/String;

.field public final c:Lf3/i0;

.field public final d:Z

.field public final e:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Lf3/i0;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk3/d;->a:Landroid/content/Context;

    iput-object p2, p0, Lk3/d;->b:Ljava/lang/String;

    iput-object p3, p0, Lk3/d;->c:Lf3/i0;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lk3/d;->d:Z

    iput-boolean p1, p0, Lk3/d;->e:Z

    return-void
.end method

.method public static final a(Landroid/content/Context;)Lk3/c;
    .locals 1

    const-string v0, "context"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lk3/c;

    invoke-direct {v0, p0}, Lk3/c;-><init>(Landroid/content/Context;)V

    return-object v0
.end method
