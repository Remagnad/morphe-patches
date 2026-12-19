.class public final Lh4/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lh4/b;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Lg4/e;

.field public final c:Lg4/a;

.field public final d:Z

.field public final e:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;Lg4/e;Lg4/a;ZZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh4/a;->a:Ljava/lang/String;

    iput-object p2, p0, Lh4/a;->b:Lg4/e;

    iput-object p3, p0, Lh4/a;->c:Lg4/a;

    iput-boolean p4, p0, Lh4/a;->d:Z

    iput-boolean p5, p0, Lh4/a;->e:Z

    return-void
.end method


# virtual methods
.method public final a(La4/x;Li4/b;)Lc4/d;
    .locals 1

    new-instance v0, Lc4/g;

    invoke-direct {v0, p1, p2, p0}, Lc4/g;-><init>(La4/x;Li4/b;Lh4/a;)V

    return-object v0
.end method
