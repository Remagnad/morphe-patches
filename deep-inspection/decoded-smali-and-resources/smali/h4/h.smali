.class public final Lh4/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lh4/b;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:I

.field public final c:Lg4/b;

.field public final d:Lg4/e;

.field public final e:Lg4/b;

.field public final f:Lg4/b;

.field public final g:Lg4/b;

.field public final h:Lg4/b;

.field public final i:Lg4/b;

.field public final j:Z

.field public final k:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;ILg4/b;Lg4/e;Lg4/b;Lg4/b;Lg4/b;Lg4/b;Lg4/b;ZZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh4/h;->a:Ljava/lang/String;

    iput p2, p0, Lh4/h;->b:I

    iput-object p3, p0, Lh4/h;->c:Lg4/b;

    iput-object p4, p0, Lh4/h;->d:Lg4/e;

    iput-object p5, p0, Lh4/h;->e:Lg4/b;

    iput-object p6, p0, Lh4/h;->f:Lg4/b;

    iput-object p7, p0, Lh4/h;->g:Lg4/b;

    iput-object p8, p0, Lh4/h;->h:Lg4/b;

    iput-object p9, p0, Lh4/h;->i:Lg4/b;

    iput-boolean p10, p0, Lh4/h;->j:Z

    iput-boolean p11, p0, Lh4/h;->k:Z

    return-void
.end method


# virtual methods
.method public final a(La4/x;Li4/b;)Lc4/d;
    .locals 1

    new-instance v0, Lc4/o;

    invoke-direct {v0, p1, p2, p0}, Lc4/o;-><init>(La4/x;Li4/b;Lh4/h;)V

    return-object v0
.end method
