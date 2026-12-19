.class public final Lh4/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lh4/b;


# instance fields
.field public final a:I

.field public final b:Landroid/graphics/Path$FillType;

.field public final c:Lg4/a;

.field public final d:Lg4/a;

.field public final e:Lg4/a;

.field public final f:Lg4/a;

.field public final g:Ljava/lang/String;

.field public final h:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;ILandroid/graphics/Path$FillType;Lg4/a;Lg4/a;Lg4/a;Lg4/a;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Lh4/d;->a:I

    iput-object p3, p0, Lh4/d;->b:Landroid/graphics/Path$FillType;

    iput-object p4, p0, Lh4/d;->c:Lg4/a;

    iput-object p5, p0, Lh4/d;->d:Lg4/a;

    iput-object p6, p0, Lh4/d;->e:Lg4/a;

    iput-object p7, p0, Lh4/d;->f:Lg4/a;

    iput-object p1, p0, Lh4/d;->g:Ljava/lang/String;

    iput-boolean p8, p0, Lh4/d;->h:Z

    return-void
.end method


# virtual methods
.method public final a(La4/x;Li4/b;)Lc4/d;
    .locals 1

    new-instance v0, Lc4/i;

    invoke-direct {v0, p1, p2, p0}, Lc4/i;-><init>(La4/x;Li4/b;Lh4/d;)V

    return-object v0
.end method
