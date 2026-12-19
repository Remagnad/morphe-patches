.class public final Lh4/o;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lh4/b;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Lg4/b;

.field public final c:Ljava/util/List;

.field public final d:Lg4/a;

.field public final e:Lg4/a;

.field public final f:Lg4/b;

.field public final g:I

.field public final h:I

.field public final i:F

.field public final j:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;Lg4/b;Ljava/util/ArrayList;Lg4/a;Lg4/a;Lg4/b;IIFZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh4/o;->a:Ljava/lang/String;

    iput-object p2, p0, Lh4/o;->b:Lg4/b;

    iput-object p3, p0, Lh4/o;->c:Ljava/util/List;

    iput-object p4, p0, Lh4/o;->d:Lg4/a;

    iput-object p5, p0, Lh4/o;->e:Lg4/a;

    iput-object p6, p0, Lh4/o;->f:Lg4/b;

    iput p7, p0, Lh4/o;->g:I

    iput p8, p0, Lh4/o;->h:I

    iput p9, p0, Lh4/o;->i:F

    iput-boolean p10, p0, Lh4/o;->j:Z

    return-void
.end method


# virtual methods
.method public final a(La4/x;Li4/b;)Lc4/d;
    .locals 1

    new-instance v0, Lc4/t;

    invoke-direct {v0, p1, p2, p0}, Lc4/t;-><init>(La4/x;Li4/b;Lh4/o;)V

    return-object v0
.end method
