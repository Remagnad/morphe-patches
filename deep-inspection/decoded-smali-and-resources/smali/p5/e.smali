.class public final Lp5/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lj5/m;
.implements Ljava/io/Serializable;


# static fields
.field public static final m:Lm5/i;


# instance fields
.field public final e:Lp5/d;

.field public final h:Lj5/n;

.field public final i:Z

.field public transient j:I

.field public k:Lkotlin/jvm/internal/b;

.field public l:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lm5/i;

    invoke-direct {v0}, Lm5/i;-><init>()V

    sput-object v0, Lp5/e;->m:Lm5/i;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lp5/d;->j:Lp5/d;

    iput-object v0, p0, Lp5/e;->e:Lp5/d;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lp5/e;->i:Z

    sget-object v0, Lp5/e;->m:Lm5/i;

    iput-object v0, p0, Lp5/e;->h:Lj5/n;

    sget-object v0, Lj5/m;->b:Lkotlin/jvm/internal/b;

    iput-object v0, p0, Lp5/e;->k:Lkotlin/jvm/internal/b;

    const-string v0, " : "

    iput-object v0, p0, Lp5/e;->l:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a(Lj5/e;I)V
    .locals 2

    iget-object v0, p0, Lp5/e;->e:Lp5/d;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v1, p0, Lp5/e;->j:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lp5/e;->j:I

    if-lez p2, :cond_0

    invoke-virtual {v0, p1, v1}, Lp5/d;->a(Lj5/e;I)V

    goto :goto_0

    :cond_0
    const/16 p0, 0x20

    invoke-virtual {p1, p0}, Lj5/e;->j0(C)V

    :goto_0
    const/16 p0, 0x7d

    invoke-virtual {p1, p0}, Lj5/e;->j0(C)V

    return-void
.end method
