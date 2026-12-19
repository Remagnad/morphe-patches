.class public final Lh4/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lh4/b;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:I

.field public final c:Lg4/a;

.field public final d:Lg4/a;

.field public final e:Lg4/a;

.field public final f:Lg4/a;

.field public final g:Lg4/b;

.field public final h:I

.field public final i:I

.field public final j:F

.field public final k:Ljava/util/List;

.field public final l:Lg4/b;

.field public final m:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;ILg4/a;Lg4/a;Lg4/a;Lg4/a;Lg4/b;IIFLjava/util/ArrayList;Lg4/b;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh4/e;->a:Ljava/lang/String;

    iput p2, p0, Lh4/e;->b:I

    iput-object p3, p0, Lh4/e;->c:Lg4/a;

    iput-object p4, p0, Lh4/e;->d:Lg4/a;

    iput-object p5, p0, Lh4/e;->e:Lg4/a;

    iput-object p6, p0, Lh4/e;->f:Lg4/a;

    iput-object p7, p0, Lh4/e;->g:Lg4/b;

    iput p8, p0, Lh4/e;->h:I

    iput p9, p0, Lh4/e;->i:I

    iput p10, p0, Lh4/e;->j:F

    iput-object p11, p0, Lh4/e;->k:Ljava/util/List;

    iput-object p12, p0, Lh4/e;->l:Lg4/b;

    iput-boolean p13, p0, Lh4/e;->m:Z

    return-void
.end method


# virtual methods
.method public final a(La4/x;Li4/b;)Lc4/d;
    .locals 1

    new-instance v0, Lc4/j;

    invoke-direct {v0, p1, p2, p0}, Lc4/j;-><init>(La4/x;Li4/b;Lh4/e;)V

    return-object v0
.end method
